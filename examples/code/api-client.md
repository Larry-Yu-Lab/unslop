# Example: TypeScript API Client (Code & Architecture)

Task: *Add a small helper in `src/lib/billing.ts` to fetch an invoice by ID from an internal REST service.*

## Before (AI Slop)

```ts
// ==========================================================
// INTERFACES & TYPES
// ==========================================================

export interface IInvoice {
  id: string;
  amountCents: number;
  status: 'paid' | 'open' | 'void';
}

export interface IInvoiceClientConfig {
  baseUrl: string;
  apiKey: string;
  timeoutMs?: number;
}

export interface IInvoiceClient {
  getInvoiceById(invoiceId: string): Promise<IInvoice | null>;
}

// ==========================================================
// CLIENT IMPLEMENTATION
// ==========================================================

/**
 * Service class responsible for interacting with the Billing API.
 */
export class BillingInvoiceClient implements IInvoiceClient {
  private readonly config: Required<IInvoiceClientConfig>;

  /**
   * Creates a new BillingInvoiceClient instance.
   * @param config - The configuration options for the client.
   */
  constructor(config: IInvoiceClientConfig) {
    this.config = {
      timeoutMs: 5000,
      ...config,
    };
  }

  /**
   * Fetches an invoice by its unique identifier.
   * @param invoiceId - The ID of the invoice to retrieve.
   * @returns A Promise resolving to the Invoice or null if not found.
   */
  async getInvoiceById(invoiceId: string): Promise<IInvoice | null> {
    try {
      // Validate input parameter
      if (!invoiceId || typeof invoiceId !== 'string') {
        throw new Error('Invalid invoice ID provided');
      }

      // Build the request URL
      const url = `${this.config.baseUrl}/invoices/${encodeURIComponent(invoiceId)}`;

      // Execute the HTTP GET request
      const response = await fetch(url, {
        method: 'GET',
        headers: {
          Authorization: `Bearer ${this.config.apiKey}`,
          'Content-Type': 'application/json',
        },
        signal: AbortSignal.timeout(this.config.timeoutMs),
      });

      // Check if response is OK
      if (!response.ok) {
        return null;
      }

      // Parse and return JSON payload
      const data = (await response.json()) as IInvoice;
      return data;
    } catch (error) {
      // Log error and return null gracefully
      console.error('Failed to fetch invoice:', error);
      return null;
    }
  }
}

// ==========================================================
// FACTORY
// ==========================================================

export class InvoiceClientFactory {
  static create(config: IInvoiceClientConfig): IInvoiceClient {
    return new BillingInvoiceClient(config);
  }
}
```

## After

```ts
export interface Invoice {
  id: string;
  amountCents: number;
  status: 'paid' | 'open' | 'void';
}

export class BillingApiError extends Error {
  constructor(
    public readonly status: number,
    message: string,
  ) {
    super(message);
    this.name = 'BillingApiError';
  }
}

export async function fetchInvoice(
  invoiceId: string,
  opts: { baseUrl: string; apiKey: string; timeoutMs?: number },
): Promise<Invoice | null> {
  const url = `${opts.baseUrl}/invoices/${encodeURIComponent(invoiceId)}`;
  const response = await fetch(url, {
    headers: { Authorization: `Bearer ${opts.apiKey}` },
    signal: AbortSignal.timeout(opts.timeoutMs ?? 5000),
  });

  if (response.status === 404) {
    return null;
  }
  if (!response.ok) {
    // Include status so callers can distinguish 5xx retries from 401/403 auth failures.
    throw new BillingApiError(response.status, `Billing API returned ${response.status}`);
  }

  return (await response.json()) as Invoice;
}
```

## What Changed and Why

1. **Removed single-use OOP ceremony**: Collapsed `IInvoiceClient`, `BillingInvoiceClient`, and `InvoiceClientFactory` into a single `fetchInvoice` function.
2. **Fixed silent error swallowing**: The original `catch` block turned network timeouts, `401 Unauthorized`, and `500` outages into `null` (indistinguishable from a `404`). Now `404` returns `null` and real failures throw `BillingApiError` with the HTTP status.
3. **Deleted narrating comments, type-repeating JSDoc, and section banners**: Removed 25+ lines of comments (`// Build the request URL`, `@param invoiceId - The ID...`, `// ==== FACTORY ====`) and left one concise *why* comment explaining the typed error.
4. **Removed redundant runtime check**: `invoiceId` is already typed as `string` at compile time, and `GET` requests do not need a `Content-Type: application/json` request header.
