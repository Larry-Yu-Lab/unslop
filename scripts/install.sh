#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"

TARGET="."
SKILLS_ARG=""
RULES_ARG=""
SKILLS_DIR_OVERRIDE=""
DRY_RUN=0
FORCE=0

usage() {
  cat <<'EOF'
Install unslop skills and/or IDE rules into a target repository.

Usage:
  install.sh [options]

Options:
  --target <dir>         Target repository path (default: .)
  --skills <list>        Comma-separated skills: all, ui, writing, code, visuals
  --rules <tool>         Rule target: antigravity, agents, gemini, claude, cursor, copilot
  --skills-dir <path>    Override relative skills destination (default: .agents/skills, or .claude/skills for --rules claude)
  --dry-run              Print planned file copies without modifying disk
  --force                Overwrite existing destination files
  -h, --help             Show this help message

Examples:
  install.sh --target . --skills all --rules antigravity
  install.sh --target ../my-app --skills ui,code --rules cursor
  install.sh --target . --rules claude --skills writing
EOF
}

log() {
  printf '%s\n' "$*"
}

warn() {
  printf 'warning: %s\n' "$*" >&2
}

die() {
  printf 'error: %s\n' "$*" >&2
  exit 1
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --target)
      [[ $# -ge 2 ]] || die "--target requires a directory argument"
      TARGET="$2"
      shift 2
      ;;
    --skills)
      [[ $# -ge 2 ]] || die "--skills requires a value"
      SKILLS_ARG="$2"
      shift 2
      ;;
    --rules)
      [[ $# -ge 2 ]] || die "--rules requires a tool name"
      RULES_ARG="$2"
      shift 2
      ;;
    --skills-dir)
      [[ $# -ge 2 ]] || die "--skills-dir requires a path"
      SKILLS_DIR_OVERRIDE="$2"
      shift 2
      ;;
    --dry-run)
      DRY_RUN=1
      shift
      ;;
    --force)
      FORCE=1
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      die "unknown option: $1 (run with --help)"
      ;;
  esac
done

if [[ -z "$SKILLS_ARG" && -z "$RULES_ARG" ]]; then
  usage
  exit 1
fi

copy_file() {
  local src="$1"
  local dst="$2"

  if [[ ! -f "$src" ]]; then
    die "missing source file: $src"
  fi

  if [[ -e "$dst" && "$FORCE" -ne 1 ]]; then
    warn "skipping existing file (use --force to overwrite): $dst"
    return 0
  fi

  if [[ "$DRY_RUN" -eq 1 ]]; then
    log "[dry-run] copy $src -> $dst"
    return 0
  fi

  mkdir -p "$(dirname "$dst")"
  cp "$src" "$dst"
  log "installed: $dst"
}

copy_dir_files() {
  local src_dir="$1"
  local dst_dir="$2"
  local rel src dst

  while IFS= read -r -d '' src; do
    rel="${src#${src_dir}/}"
    dst="${dst_dir}/${rel}"
    copy_file "$src" "$dst"
  done < <(find "$src_dir" -type f -print0)
}

resolve_skill_name() {
  case "$1" in
    all) printf 'unslop-all' ;;
    ui) printf 'unslop-ui' ;;
    writing) printf 'unslop-writing' ;;
    code) printf 'unslop-code' ;;
    visuals) printf 'unslop-visuals' ;;
    unslop-all|unslop-ui|unslop-writing|unslop-code|unslop-visuals) printf '%s' "$1" ;;
    *) die "unknown skill '$1' (expected: all, ui, writing, code, visuals)" ;;
  esac
}

if [[ "$DRY_RUN" -eq 0 ]]; then
  mkdir -p "$TARGET"
  TARGET="$(cd "$TARGET" && pwd)"
fi

if [[ -n "$RULES_ARG" ]]; then
  case "$RULES_ARG" in
    antigravity|agents)
      copy_file "${REPO_ROOT}/ide-rules/AGENTS.md" "${TARGET}/AGENTS.md"
      ;;
    gemini)
      copy_file "${REPO_ROOT}/ide-rules/GEMINI.md" "${TARGET}/GEMINI.md"
      ;;
    claude)
      copy_file "${REPO_ROOT}/ide-rules/CLAUDE.md" "${TARGET}/CLAUDE.md"
      ;;
    copilot)
      copy_file "${REPO_ROOT}/ide-rules/copilot-instructions.md" "${TARGET}/.github/copilot-instructions.md"
      ;;
    cursor)
      copy_dir_files "${REPO_ROOT}/ide-rules/cursor" "${TARGET}/.cursor/rules"
      ;;
    *)
      die "unknown --rules target '$RULES_ARG' (expected: antigravity, agents, gemini, claude, cursor, copilot)"
      ;;
  esac
fi

if [[ -n "$SKILLS_ARG" ]]; then
  if [[ -n "$SKILLS_DIR_OVERRIDE" ]]; then
    skills_rel="$SKILLS_DIR_OVERRIDE"
  elif [[ "$RULES_ARG" == "claude" ]]; then
    skills_rel=".claude/skills"
  else
    skills_rel=".agents/skills"
  fi

  IFS=',' read -r -a requested_skills <<< "$SKILLS_ARG"
  if [[ " ${requested_skills[*]} " == *" all "* ]]; then
    install_list=(unslop-all unslop-ui unslop-writing unslop-code unslop-visuals)
  else
    install_list=()
    for item in "${requested_skills[@]}"; do
      [[ -n "$item" ]] || continue
      install_list+=("$(resolve_skill_name "$item")")
    done
  fi

  for skill_name in "${install_list[@]}"; do
    copy_dir_files "${REPO_ROOT}/skills/${skill_name}" "${TARGET}/${skills_rel}/${skill_name}"
  done
fi
