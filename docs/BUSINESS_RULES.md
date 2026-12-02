# FinanceControl — Business Rules

## 1. Overview

This document defines the business rules and financial operations of FinanceControl.

The objective is to ensure consistency, accuracy, and security across all financial operations performed through ChatGPT and the Web Dashboard.

These rules guide backend development, database operations, financial calculations, and future MCP integration.

The current database provides the foundational structures for users, accounts, categories, transactions, bills, credit card invoices, and invoice-transaction associations. Application-level validation and financial workflows will be implemented in the backend.

## 2. User Management

- Every user must have an individual account.
- Each user must have access only to their own financial information.
- Every financial record must be associated with a user ID.
- Users must be authenticated before performing protected operations.
- Users cannot access or modify another user's financial records.
- Every protected operation must validate the authenticated user's ownership of the requested resource.
- The backend must never trust a user ID supplied by the client as proof of ownership.

The database uses foreign keys and composite ownership relationships to help prevent financial records from being associated with another user's accounts, categories, transactions, or invoices.

## 3. Account Management

Accounts represent the financial accounts managed by a user.

The current database supports the following account types:

| Account Type | Description |
|---|---|
| CHECKING | Checking account |
| SAVINGS | Savings account |
| CREDIT | Credit card account |

Rules:

- Every account must belong to a user.
- Every account must have a name.
- Every account must have a valid account type.
- Users may only access their own accounts.
- Transactions must reference an account belonging to the same user.
- Bills must reference an account belonging to the same user.
- Invoices must reference a valid account belonging to the same user.
- Only accounts with the CREDIT type may be used for credit card invoices.
- Account deletion must not compromise existing financial history.

Credit limits, billing closing days, and payment due days are not currently stored in the database. These properties require additional implementation before they can be used by the application.

## 4. Income Management

Income represents money received by the user.

Examples:

- Salary
- Freelance payments
- Sales
- Investments
- Other earnings

Rules:

- Every income must have an amount greater than zero.
- Every income must have a description.
- Every income must have a transaction date.
- Every income must belong to a category with the INCOME type.
- Every income must be associated with a user.
- Every income must reference an account belonging to the same user.
- Registering a completed income increases the corresponding account balance.
- Cancelled transactions must not affect financial balances.
- Pending transactions must not be treated as completed income.

## 5. Expense Management

Expenses represent money spent by the user.

Examples:

- Groceries
- Transportation
- Housing
- Education
- Entertainment
- Healthcare

Rules:

- Every expense must have an amount greater than zero.
- Every expense must have a description.
- Every expense must have a transaction date.
- Every expense must belong to a category with the EXPENSE type.
- Every expense must be associated with a user.
- Every expense must reference an account belonging to the same user.
- Registering a completed expense decreases the corresponding account balance.
- Cancelled transactions must not affect financial balances.
- Pending transactions must not be treated as completed expenses.

Credit card purchases must be registered as expenses associated with the corresponding credit card account.

A credit card invoice groups eligible purchases. It does not represent a second expense for those purchases.

## 6. Bill Management

Bills represent regular financial obligations that must be paid.

Each bill must contain:

- Description
- Amount
- Due date
- Category
- Associated account
- Payment status
- User ID

Bill statuses:

| Status | Description |
|---|---|
| PENDING | Awaiting payment |
| PAID | Payment completed |
| OVERDUE | Past due date without payment |
| CANCELLED | Bill cancelled |

Rules:

- Every bill must belong to a user.
- Every bill must have an amount greater than zero.
- Every bill must have a description and due date.
- Every bill must reference a category belonging to the same user.
- Every bill must reference an account belonging to the same user.
- Creating a bill does not immediately decrease the available balance.
- A pending bill must not be counted as a completed expense.
- A bill becomes overdue when its due date has passed and it remains unpaid.
- Paying a bill changes its status to PAID.
- A paid bill must not be paid again.
- Cancelled bills must not affect the available balance.
- Bill payment operations must preserve a traceable payment history.

The current database supports bill registration and status storage. Dedicated payment records are not yet implemented.

## 7. Payment Management

When a user pays a bill, the planned workflow is:

1. The system identifies the bill.
2. The system verifies that the bill belongs to the authenticated user.
3. The system checks whether the bill is eligible for payment.
4. The system validates the payment amount and account.
5. The system registers the payment.
6. The system creates the corresponding financial transaction when required by the payment model.
7. The bill status changes to PAID.
8. The system records the payment information.
9. The operation is committed atomically.

Rules:

- A bill that has already been paid cannot be paid again.
- A cancelled bill cannot be paid.
- Payment amounts must be valid and greater than zero.
- Payment operations must be atomic.
- Duplicate requests must not create duplicate payments.
- Payment records must belong to the authenticated user.
- The payment date and payment account must be preserved.
- Failed payment operations must not leave partially updated financial records.

**Current limitation:** The database does not yet contain a dedicated bill payment table. Payment persistence, idempotency, and payment audit records must be implemented before this workflow is considered complete.

## 8. Recurring Bills

Recurring bills represent financial obligations that repeat over time.

Examples:

- Rent
- Internet
- Electricity
- College tuition
- Subscriptions

Rules:

- Users can configure recurring bills.
- Each recurring bill must have a frequency.
- The system generates individual bill occurrences.
- Each occurrence has its own due date and payment status.
- Paying one occurrence must not automatically mark future occurrences as paid.
- Cancelled recurring bills must not generate new occurrences.
- Each generated bill must belong to the same user as its recurring configuration.
- Duplicate occurrences must be prevented.

Recurring bill configuration and automatic generation are planned features. The current database does not yet contain a dedicated recurring bill structure.

## 9. Transfers

Transfers represent money moved between accounts belonging to the same user.

Rules:

- Every transfer must have a source account.
- Every transfer must have a destination account.
- Both accounts must belong to the authenticated user.
- The source and destination accounts must be different.
- The transferred amount must be greater than zero.
- The source account balance decreases.
- The destination account balance increases.
- Transfers must not be counted as income or expenses in consolidated financial reports.
- Both sides of a transfer must be processed atomically.
- Failed transfers must not leave only one side recorded.

Transfers are planned functionality. The current database does not yet contain a dedicated transfer model.

## 10. Balance Calculation

Account balances and consolidated financial balances must be calculated consistently.

For an account that supports ordinary income and expense transactions:

**Account Balance = Opening Balance + Completed Income - Completed Expenses**

The consolidated balance is the sum of the balances of eligible non-credit accounts.

Rules:

- Only completed transactions affect balances.
- Pending transactions do not affect completed financial balances.
- Cancelled transactions do not affect balances.
- Pending bills do not decrease the available balance.
- Paid bills must be reflected through their corresponding financial transaction or payment accounting.
- Transfers between accounts do not change the consolidated balance.
- Credit card purchases are expenses and must be reflected in financial expense reports.
- Credit card invoice payments must not create a second expense for purchases already recorded.
- Financial calculations must use decimal-safe numeric types, such as Java BigDecimal.
- The system must avoid floating-point arithmetic for monetary values.

The current database does not contain an opening balance field or a stored balance column. The backend must define how opening balances are introduced and calculate balances from the available financial records.

Credit card liabilities must be reported separately from cash and bank account balances to avoid misleading available-balance calculations.

## 11. Categories

Categories organize financial transactions.

Examples:

Income:
- Salary
- Investments
- Freelance
- Sales

Expenses:
- Housing
- Food
- Transportation
- Education
- Healthcare
- Entertainment

Rules:

- Categories must belong to a user or be explicitly defined as shared system categories.
- Each category must have a valid type: INCOME or EXPENSE.
- Income transactions must use INCOME categories.
- Expense transactions must use EXPENSE categories.
- Users may create custom categories.
- Transactions and bills must reference categories belonging to the same user.
- Categories associated with historical transactions must not be deleted in a way that compromises financial history.
- Category changes must not silently alter historical financial records.

The current database associates categories with individual users and enforces ownership relationships for transactions and bills.

Shared system categories are not currently implemented.

## 12. Credit Card Invoice Management

Credit card invoices represent billing periods for credit card accounts.

The current database includes:

- `invoices` — Stores invoice information and billing periods.
- `invoice_transactions` — Associates transactions with invoices.

Invoice statuses:

| Status | Description |
|---|---|
| OPEN | Invoice is open |
| CLOSED | Invoice has been closed |
| OVERDUE | Invoice is past its due date and remains unpaid |
| CANCELLED | Invoice cancelled |
| PAID | Invoice paid |

Rules:

- Every invoice must belong to a user.
- Every invoice must reference an account belonging to the same user.
- The associated account must have the CREDIT account type.
- Every invoice must have a start date, end date, and due date.
- The start date must not be later than the end date.
- The invoice total must not be negative.
- An invoice must only include eligible transactions from its billing period.
- Linked transactions must belong to the same user.
- Linked transactions must belong to the same credit card account.
- Only EXPENSE transactions may be associated with a credit card invoice.
- A transaction must not be duplicated within the same invoice.
- Invoice totals must be consistent with their associated transactions and any explicitly supported adjustments.

The database already enforces user ownership for invoices and invoice-linked transactions. It also prevents duplicate associations between the same invoice and transaction.

However, the database does not currently guarantee that a transaction can belong to only one invoice. If the business rule requires one invoice per transaction, an additional uniqueness constraint must be implemented.

The backend must validate account type, transaction type, billing period, and account consistency.

## 13. Credit Card Invoice Payment

Credit card invoice payment represents settlement of the outstanding credit card liability.

Rules:

- Only invoices belonging to the authenticated user may be paid.
- Only eligible invoices may be paid.
- Payment must use a valid account belonging to the same user.
- The payment amount must be validated against the outstanding invoice amount.
- Payment must update the invoice status appropriately.
- Payment information must be preserved for audit and reconciliation.
- Duplicate invoice payments must be prevented.
- Payment operations must be atomic.

**Important financial rule:**

Credit card purchases are already recorded as expenses when they occur.

Therefore, paying a credit card invoice must not create another expense transaction for the same purchases.

The invoice payment must instead represent the settlement of the credit card liability and the corresponding reduction in the paying account.

**Current limitation:** The database does not yet contain a dedicated invoice payment or settlement table. Payment persistence, partial payment handling, and settlement history require additional implementation.

## 14. ChatGPT Assistant Rules

The FinanceControl assistant must understand natural language financial commands.

Examples:

| User Message | Expected Operation |
|---|---|
| I received R$ 2,000 today | Register income |
| I spent R$ 50 on groceries | Register expense |
| I paid my internet bill | Register bill payment |
| What is my current balance? | Retrieve balance |
| Show my pending bills | List pending bills |
| How much did I spend this month? | Generate expense summary |
| Show my credit card invoices | List credit card invoices |
| What is my current invoice total? | Retrieve invoice information |

Rules:

- The assistant must identify the intended operation.
- The assistant must extract relevant financial information.
- Ambiguous information must be clarified before executing operations.
- The assistant must not invent financial values.
- The assistant must not assume an account, category, or bill when multiple options are possible.
- Financial changes must only be confirmed after successful backend execution.
- Sensitive operations must require appropriate authorization.
- The assistant must never expose another user's financial information.
- The assistant must communicate backend errors clearly.
- The assistant must not claim that an operation succeeded if the backend did not confirm it.

The MCP Server will act as an integration layer. Financial business rules and authorization must remain enforced by the backend.

## 15. Data Validation

All financial operations must validate:

- Amounts greater than zero when required.
- Valid transaction dates.
- Valid due dates.
- Valid categories.
- Compatible category and transaction types.
- Authenticated user ownership.
- Account ownership.
- Account type where required.
- Required fields.
- Operation permissions.
- Valid transaction statuses.
- Valid invoice periods.
- Invoice and transaction consistency.
- Duplicate payment prevention.

Invalid operations must return clear and consistent error messages.

The backend must validate all input data even when the frontend or MCP Server has already performed validation.

## 16. Transaction History and Audit

FinanceControl must maintain a reliable financial history.

Rules:

- Transactions must have creation timestamps.
- Financial modifications must be traceable.
- Important changes must be recorded in an audit log.
- Historical records must not be silently modified.
- Corrections and cancellations must preserve an appropriate audit trail.
- Payment records must preserve payment dates and related financial references.
- Financial operations involving multiple database records must be atomic.

The current database contains creation timestamps for its main records. A dedicated audit log and complete payment history structures are still planned.

## 17. Financial Reports

The system must generate:

- Daily financial summaries.
- Monthly financial summaries.
- Annual financial summaries.
- Income reports.
- Expense reports.
- Category-based spending reports.
- Pending bill reports.
- Paid bill reports.
- Credit card invoice summaries.
- Account balance summaries.

Rules:

- All reports must be restricted to the authenticated user's financial information.
- Reports must use consistent transaction status rules.
- Pending and cancelled transactions must not be included as completed income or expenses.
- Transfers must not be counted as consolidated income or expenses.
- Credit card purchases must be counted as expenses only once.
- Credit card invoice payments must not duplicate purchase expenses.
- Report periods must use the appropriate transaction dates or due dates for the requested metric.

## 18. Security Rules

- Authentication is required for protected operations.
- Every financial operation must enforce user ownership.
- Passwords must never be stored in plain text.
- Sensitive information must be protected.
- API requests must be validated.
- Communication must use HTTPS in production.
- Account linking with ChatGPT must follow a secure authorization flow.
- Authorization must be checked by the backend.
- Users must not be able to access another user's financial records by changing resource IDs.
- Secrets and credentials must not be committed to version control.

## 19. Implementation Status

**Status:** Business Rules Defined — Backend Implementation Pending.

### Supported by the Current Database

- [x] Individual user records.
- [x] Financial account records.
- [x] Income and expense transaction structure.
- [x] Transaction status field.
- [x] User-specific categories.
- [x] Regular bill records and statuses.
- [x] Credit card invoice records.
- [x] Invoice-transaction associations.
- [x] Ownership relationships enforced through foreign keys.
- [x] Duplicate invoice-transaction pair prevention.

### Still Requires Implementation

- [ ] Backend authentication and authorization.
- [ ] Application-level financial validation.
- [ ] Balance calculation services.
- [ ] Bill payment persistence.
- [ ] Credit card invoice payment persistence.
- [ ] Recurring bill configuration and generation.
- [ ] Transfer management.
- [ ] Credit card configuration fields.
- [ ] Dedicated audit logging.
- [ ] Financial reporting services.
- [ ] Automated tests for financial rules.

This document defines the business rules that will guide FinanceControl development. Database structures provide part of the foundation, but a rule is only considered implemented when the backend enforces it and the relevant tests validate its behavior.

Additional rules may be introduced as new functionalities are implemented.

---

**FinanceControl**

*Building smarter financial solutions through technology and innovation.*