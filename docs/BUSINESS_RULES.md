# FinanceControl — Business Rules

## 1. Overview

This document defines the business rules and financial operations of FinanceControl.

The objective is to ensure consistency, accuracy, and security across all financial operations performed through ChatGPT and the Web Dashboard.

## 2. User Management

- Every user must have an individual account.
- Each user must have access only to their own financial information.
- Every financial record must be associated with a user ID.
- Users must be authenticated before performing protected operations.
- Users cannot access or modify another user's financial records.

## 3. Income Management

Income represents money received by the user.

Examples:
- Salary
- Freelance payments
- Sales
- Investments
- Other earnings

Rules:
- Every income must have an amount.
- Every income must have a description.
- Every income must have a transaction date.
- Every income must belong to a category.
- Every income must be associated with a user.
- Registering income increases the available balance.

## 4. Expense Management

Expenses represent money spent by the user.

Examples:
- Groceries
- Transportation
- Housing
- Education
- Entertainment
- Healthcare

Rules:
- Every expense must have an amount.
- Every expense must have a description.
- Every expense must have a transaction date.
- Every expense must belong to a category.
- Every expense must be associated with a user.
- Registering an expense decreases the available balance.

## 5. Bill Management

Bills represent financial obligations that must be paid.

Each bill must contain:
- Description
- Amount
- Due date
- Category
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

- Creating a bill does not immediately decrease the available balance.
- A pending bill must not be counted as a completed expense.
- Paying a bill changes its status to PAID.
- Paying a bill creates an expense transaction.
- A bill must not generate duplicate payments.
- Cancelled bills must not affect the available balance.

## 6. Payment Management

When a user pays a bill:

1. The system identifies the bill.
2. The system verifies that the bill belongs to the authenticated user.
3. The system checks whether the bill is still pending.
4. The system registers the payment.
5. The system creates the corresponding expense transaction.
6. The bill status changes to PAID.
7. The financial balance is recalculated.

The payment operation must be atomic to prevent inconsistent financial records.

A bill that has already been paid cannot be paid again.

## 7. Recurring Bills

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

## 8. Transfers

Transfers represent money moved between accounts belonging to the same user.

Rules:

- Every transfer must have a source account.
- Every transfer must have a destination account.
- Both accounts must belong to the authenticated user.
- The transferred amount must be greater than zero.
- The source account balance decreases.
- The destination account balance increases.
- Transfers must not be counted as income or expenses in consolidated financial reports.

## 9. Balance Calculation

The available balance is calculated using:

Available Balance = Total Income - Total Expenses

Rules:

- Only confirmed financial transactions affect the balance.
- Pending bills do not decrease the available balance.
- Paid bills generate expenses.
- Transfers between accounts do not change the consolidated balance.
- Cancelled transactions must not affect the balance.

All financial calculations must use decimal-safe numeric types, such as Java BigDecimal.

## 10. Categories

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
- Income and expense categories must have compatible transaction types.
- Users may create custom categories.
- Categories associated with historical transactions must not be deleted in a way that compromises financial history.

## 11. ChatGPT Assistant Rules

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

Rules:

- The assistant must identify the intended operation.
- The assistant must extract relevant financial information.
- Ambiguous information must be clarified.
- The assistant must not invent financial values.
- Financial changes must only be confirmed after successful backend execution.
- Sensitive operations must require appropriate authorization.
- The assistant must never expose another user's financial information.

## 12. Data Validation

All financial operations must validate:

- Amounts greater than zero.
- Valid transaction dates.
- Valid categories.
- Authenticated user ownership.
- Required fields.
- Operation permissions.
- Duplicate payment prevention.

Invalid operations must return clear error messages.

## 13. Transaction History

FinanceControl must maintain a financial history.

Rules:

- Transactions must have creation timestamps.
- Financial modifications must be traceable.
- Important changes must be recorded in an audit log.
- Historical records must not be silently modified.
- Corrections and cancellations must preserve an appropriate audit trail.

## 14. Financial Reports

The system must generate:

- Daily financial summaries.
- Monthly financial summaries.
- Annual financial summaries.
- Income reports.
- Expense reports.
- Category-based spending reports.
- Pending bill reports.
- Paid bill reports.

All reports must be restricted to the authenticated user's financial information.

## 15. Security Rules

- Authentication is required for protected operations.
- Every financial operation must enforce user ownership.
- Passwords must never be stored in plain text.
- Sensitive information must be protected.
- API requests must be validated.
- Communication must use HTTPS in production.
- Account linking with ChatGPT must follow a secure authorization flow.

## 16. Project Status

**Status:** Business Rules Planning

This document defines the initial financial and operational rules of FinanceControl.

Additional rules may be introduced as new functionalities are implemented.

---

**FinanceControl**

*Building smarter financial solutions through technology and innovation.*