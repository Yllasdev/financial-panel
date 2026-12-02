# FinanceControl — REST API Specification

**Version:** 1.1  
**Status:** Revised — Aligned with Current Database  
**Base URL:** `/api/v1`

---

# 1. Overview

FinanceControl is a personal finance management system designed to help users manage income, expenses, financial accounts, categories, bills, and credit card invoices.

The REST API provides communication between the frontend, backend, database, and future ChatGPT integration through an MCP server.

**Technology Stack**
- Java 21
- Spring Boot
- Spring Security
- Spring Data JPA
- Maven
- MySQL
- JWT Authentication
- JSON
- REST API

# 2. API Standards

| Item | Standard |
|---|---|
| Architecture | REST |
| Backend | Java + Spring Boot |
| Database | MySQL |
| Data Format | JSON |
| API Versioning | `/api/v1` |
| Authentication | JWT |
| Financial Values | BigDecimal |
| Date Format | ISO 8601 |
| Communication | HTTP/HTTPS |

All protected endpoints must require authentication.

The authenticated user ID must be obtained from the security context. The backend must never trust a user ID supplied by the frontend.

## 2.1. HTTP Methods

| Method | Purpose |
|---|---|
| GET | Retrieve information |
| POST | Create resources or execute operations |
| PUT | Replace an existing resource |
| PATCH | Update specific fields |
| DELETE | Logically cancel financial records |

Financial records must preserve their history. Permanent deletion should not be used when it compromises financial history or auditing.

# 3. Current Database Structure

The `finance_tracker` database currently contains seven tables:

| Table | Responsibility |
|---|---|
| `users` | User accounts and authentication |
| `accounts` | Checking, savings, and credit card accounts |
| `categories` | Income and expense categories |
| `transactions` | Income and expense records |
| `bills` | Payable financial obligations |
| `invoices` | Credit card billing statements |
| `invoice_transactions` | Association between transactions and invoices |

## 3.1. Database Relationships and Security

The database already implements composite foreign keys to enforce ownership consistency.

- Transactions can only reference accounts belonging to the same user.
- Transactions can only reference categories belonging to the same user.
- Bills can only reference accounts and categories belonging to the same user.
- Invoices can only reference accounts belonging to the same user.
- Invoice transactions can only associate invoices and transactions belonging to the same user.

The backend must also validate ownership before executing operations.

**Current database limitation:** `transactions.status` and `bills.status` were found to allow `NULL`, despite having `PENDING` as their default value. The backend must always assign a valid status. A future database migration should change both columns to `NOT NULL` after checking existing records.

# 4. Authentication

Authentication will be implemented using Spring Security and JWT.

## 4.1. User Registration

**Endpoint:**

`POST /api/v1/auth/register`

Request:

```json
{
  "name": "John Doe",
  "email": "john@example.com",
  "password": "SecurePassword123"
}
```

Response:

```json
{
  "message": "User registered successfully"
}
```

HTTP Status: `201 Created`

Validation rules:
- Name is required.
- Email must be valid.
- Email must be unique.
- Password is required.
- Password must be securely hashed.
- Plain-text passwords must never be stored.

## 4.2. User Login

**Endpoint:**

`POST /api/v1/auth/login`

Request:

```json
{
  "email": "john@example.com",
  "password": "SecurePassword123"
}
```

Response:

```json
{
  "accessToken": "jwt_access_token",
  "tokenType": "Bearer",
  "expiresIn": 3600
}
```

HTTP Status: `200 OK`

Invalid credentials must return `401 Unauthorized` without revealing whether the email exists.

## 4.3. Authenticated User

**Endpoint:**

`GET /api/v1/users/me`

Returns the authenticated user's information:

```json
{
  "id": 1,
  "name": "John Doe",
  "email": "john@example.com"
}
```

The `password_hash` field must never be returned.

# 5. Account Management

The `accounts` table supports three account types:

| Account Type | Description |
|---|---|
| `CHECKING` | Checking account |
| `SAVINGS` | Savings account |
| `CREDIT` | Credit card account |

## 5.1. Create Account

**Endpoint:**

`POST /api/v1/accounts`

Request:

```json
{
  "name": "Main Account",
  "accountType": "CHECKING"
}
```

Credit card example:

```json
{
  "name": "Credit Card",
  "accountType": "CREDIT"
}
```

HTTP Status: `201 Created`

The backend must assign `user_id` using the authenticated user.

**Current limitation:** The `accounts` table does not contain `credit_limit`, `closing_day`, or `due_day`. These fields must not be treated as persisted account settings until a database migration adds them.

## 5.2. List Accounts

`GET /api/v1/accounts`

Returns only accounts belonging to the authenticated user.

## 5.3. Retrieve Account

`GET /api/v1/accounts/{id}`

Returns details of a specific account belonging to the authenticated user.

## 5.4. Update Account

`PATCH /api/v1/accounts/{id}`

Rules:
- The account must belong to the authenticated user.
- Account type changes must respect existing financial records.
- Existing financial history must be preserved.

# 6. Category Management

Categories organize income and expense transactions.

Supported category types:

- `INCOME`
- `EXPENSE`

## 6.1. Create Category

**Endpoint:**

`POST /api/v1/categories`

Request:

```json
{
  "name": "Salary",
  "type": "INCOME"
}
```

HTTP Status: `201 Created`

## 6.2. List Categories

`GET /api/v1/categories`

Optional filter:

`GET /api/v1/categories?type=EXPENSE`

The backend must ensure that:
- The category belongs to the authenticated user.
- The category type matches the transaction type.
- Incompatible categories are rejected.

The frontend should display only compatible categories when registering transactions. Frontend filtering does not replace backend validation.

## 6.3. Update Category

`PATCH /api/v1/categories/{id}`

Rules:
- The category must belong to the authenticated user.
- Category type changes must not invalidate existing transactions.
- Categories associated with historical transactions must not be permanently deleted.

# 7. Transaction Management

Transactions represent financial income and expenses.

Every transaction must be associated with:
- An authenticated user.
- A financial account.
- A compatible category.

## 7.1. Register Transaction

**Endpoint:**

`POST /api/v1/transactions`

Request:

```json
{
  "accountId": 1,
  "categoryId": 1,
  "description": "Monthly Salary",
  "amount": 2500.00,
  "type": "INCOME",
  "transactionDate": "2026-12-01",
  "status": "COMPLETED"
}
```

HTTP Status: `201 Created`

The backend must assign `user_id` from the authentication context.

Validation rules:
- Amount must be greater than zero.
- Account must belong to the authenticated user.
- Category must belong to the authenticated user.
- Category type must match transaction type.
- If status is omitted, the backend must use `PENDING`.

Supported transaction statuses:

| Status | Description |
|---|---|
| `PENDING` | Awaiting confirmation |
| `COMPLETED` | Successfully completed |
| `CANCELLED` | Cancelled transaction |

## 7.2. Balance Rules

- Only `COMPLETED` transactions affect completed financial totals.
- `PENDING` transactions must not affect completed totals.
- `CANCELLED` transactions must not affect financial totals.
- Completed income increases the corresponding checking or savings balance.
- Completed expenses decrease the corresponding checking or savings balance.
- Status changes must trigger the appropriate recalculation.

## 7.3. Credit Card Transactions

Transactions associated with a `CREDIT` account represent credit card purchases.

Rules:
- Credit card purchases must be registered as `EXPENSE`.
- They must use an `EXPENSE` category.
- They must belong to the corresponding credit card account.
- Completed purchases must be included in expense reports.
- Pending purchases must be excluded from completed expense totals.
- Credit card purchases must contribute to the outstanding credit card balance.
- Credit card purchases must not immediately reduce checking or savings balances.
- Purchases must be associated with the appropriate billing period.

The backend must validate all these rules.

Credit card purchases are counted as expenses when they occur. Paying a credit card statement must not create a second expense for the same purchases.

**Current limitation:** Automatic billing-period assignment requires credit card closing-day configuration, which is not yet stored in the current database.

## 7.4. List Transactions

`GET /api/v1/transactions`

Optional query parameters:
- `type`
- `status`
- `startDate`
- `endDate`
- `categoryId`
- `accountId`
- `page`
- `size`

## 7.5. Retrieve Transaction

`GET /api/v1/transactions/{id}`

The transaction must belong to the authenticated user.

## 7.6. Update Transaction

`PATCH /api/v1/transactions/{id}`

Rules:
- The transaction must belong to the authenticated user.
- Updated categories must match the transaction type.
- Updated accounts must belong to the authenticated user.
- Status changes must follow the defined rules.
- Financial calculations must be updated when necessary.
- Credit card invoice associations must remain consistent.

## 7.7. Cancel Transaction

`DELETE /api/v1/transactions/{id}`

This operation must update the transaction status to `CANCELLED` instead of permanently deleting the record.

Cancelled transactions must not affect financial calculations.

# 8. Bill Management

The `bills` table represents regular payable financial obligations.

Examples:
- Electricity bills.
- Internet bills.
- Rent.
- Monthly subscriptions.
- Other recurring or one-time obligations.

**Important distinction:** The current `bills` table does not contain a `bill_type` column. Credit card statements are represented by `invoices`, not by `bills`.

## 8.1. Create Bill

**Endpoint:**

`POST /api/v1/bills`

Request:

```json
{
  "accountId": 1,
  "categoryId": 2,
  "description": "Internet Bill",
  "amount": 120.00,
  "dueDate": "2026-12-10"
}
```

HTTP Status: `201 Created`

Rules:
- The bill must belong to the authenticated user.
- The account must belong to the authenticated user.
- The category must belong to the authenticated user.
- The category must be an `EXPENSE` category.
- The initial status must be `PENDING`.
- Amount must be greater than zero.
- Creating a bill must not immediately create an expense transaction.

## 8.2. List Bills

`GET /api/v1/bills`

Optional filters:
- `status`
- `startDate`
- `endDate`

Supported statuses:

- `PENDING`
- `PAID`
- `OVERDUE`
- `CANCELLED`

## 8.3. Retrieve Bill

`GET /api/v1/bills/{id}`

The bill must belong to the authenticated user.

## 8.4. Update Bill

`PATCH /api/v1/bills/{id}`

The backend must validate ownership, amount, due date, and permitted status transitions.

## 8.5. Bill Payment — Not Yet Implemented

The current database does not have a dedicated bill payment table.

It cannot persist all the information required for an auditable payment workflow, such as:
- Payment date.
- Payment account.
- Associated transaction.
- Payment history.
- Duplicate payment protection.

Therefore, the endpoint:

`POST /api/v1/bills/{id}/payments`

must remain unavailable until a suitable database migration is implemented.

A future payment operation must be atomic and prevent duplicate payments.

# 9. Credit Card Management

Credit cards are represented by accounts with type `CREDIT`.

The `invoices` table represents credit card billing statements.

## 9.1. Current Invoice Structure

The current `invoices` table contains:

| Field | Description |
|---|---|
| `id` | Invoice identifier |
| `user_id` | Invoice owner |
| `account_id` | Associated credit card account |
| `start_date` | Billing period start |
| `end_date` | Billing period end |
| `closed_at` | Statement closing timestamp |
| `due_date` | Payment due date |
| `total_amount` | Statement total |
| `status` | Invoice status |
| `created_at` | Creation timestamp |

Supported invoice statuses:

- `OPEN`
- `CLOSED`
- `OVERDUE`
- `CANCELLED`
- `PAID`

The backend must verify that the associated account has type `CREDIT`.

The database currently validates account ownership but does not enforce the account type.

## 9.2. List Credit Card Invoices

**Endpoint:**

`GET /api/v1/accounts/{accountId}/invoices`

Returns invoices associated with a specific credit card.

The account must belong to the authenticated user and have type `CREDIT`.

Optional filters:
- `status`
- `year`

## 9.3. Retrieve Invoice

**Endpoint:**

`GET /api/v1/accounts/{accountId}/invoices/{invoiceId}`

Returns details of a specific invoice.

The invoice must belong to the specified account and authenticated user.

## 9.4. List Invoice Transactions

**Endpoint:**

`GET /api/v1/invoices/{invoiceId}/transactions`

Returns transactions associated with a specific invoice.

The `invoice_transactions` table stores:
- `user_id`
- `invoice_id`
- `transaction_id`
- `created_at`

The composite foreign keys enforce same-user ownership.

Additional backend validation is required:
- Only `EXPENSE` transactions may be associated with invoices.
- The transaction must use the same credit card account as the invoice.
- The transaction must belong to the correct billing period.
- The transaction must not be associated with more than one invoice.
- Invoice totals must be calculated by the backend.

**Important database limitation:** The current unique key prevents duplicate associations between the same invoice and transaction, but it does not prevent one transaction from being associated with two different invoices. A unique constraint on `invoice_transactions.transaction_id` is recommended if each purchase must belong to exactly one invoice.

## 9.5. Invoice Generation

The backend will be responsible for organizing credit card purchases into billing statements.

Required rules:
- Purchases must belong to the correct credit card.
- Purchases must be assigned to the correct billing period.
- Cancelled transactions must not contribute to invoice totals.
- Pending transactions must not contribute to completed invoice totals.
- Each purchase must belong to only one billing period.
- Invoice totals must be calculated from eligible associated transactions.

**Current limitation:** Automatic billing-cycle calculation cannot be implemented reliably until credit card closing-day and due-day configuration is added to the database.

## 9.6. Credit Card Invoice Payment — Not Yet Implemented

The current database does not contain a dedicated invoice payment or settlement table.

It cannot yet persist:
- Payment account.
- Payment date.
- Amount settled.
- Settlement transaction.
- Payment history.
- Duplicate payment protection.

Therefore, invoice payment must remain unavailable until a suitable settlement structure is added.

When implemented, paying a credit card invoice must settle the existing credit card liability without registering a second expense for purchases already recorded.

# 10. Financial Reports

All reports must be restricted to the authenticated user.

## 10.1. Financial Summary

**Endpoint:**

`GET /api/v1/reports/summary`

Expected information:
- Total income.
- Total expenses.
- Available cash balance.
- Pending bills.
- Paid bills.
- Outstanding credit card balance.

Only `COMPLETED` transactions must contribute to completed income and expense totals.

`PENDING` and `CANCELLED` transactions must be excluded.

Credit card purchases must be included in expense totals. Credit card statement payments must not be counted as additional expenses.

## 10.2. Monthly Report

**Endpoint:**

`GET /api/v1/reports/monthly`

Query parameters:
- `month`
- `year`

Example:

`GET /api/v1/reports/monthly?month=12&year=2026`

Expected information:
- Monthly income.
- Monthly expenses.
- Available cash balance.
- Expense distribution by category.
- Credit card purchases.
- Credit card statement totals.
- Outstanding credit card balance.

Only completed transactions must be included in completed financial totals.

## 10.3. Account Balance

**Endpoint:**

`GET /api/v1/accounts/{id}/balance`

For `CHECKING` and `SAVINGS` accounts, the balance is calculated from completed transactions.

For `CREDIT` accounts, the response must represent outstanding credit card purchases and available credit limit.

**Current limitation:** The database does not yet store credit limits, so available credit cannot be calculated until that configuration is added.

# 11. Security and Authorization

All protected endpoints must require valid JWT authentication.

Security requirements:
- Validate JWT tokens.
- Enforce user ownership.
- Protect financial operations.
- Validate all incoming data.
- Hash passwords securely using BCrypt or Argon2.
- Prevent unauthorized access to other users' data.
- Use HTTPS in production.
- Never expose stack traces, credentials, or sensitive internal information.

The authenticated user ID must always come from the Spring Security context.

The backend must validate ownership of accounts, categories, transactions, bills, and invoices.

Multi-step financial operations must use database transactions to preserve consistency.

# 12. HTTP Status Codes

| Status | Description |
|---|---|
| `200 OK` | Operation completed successfully |
| `201 Created` | Resource created successfully |
| `204 No Content` | Operation completed without response body |
| `400 Bad Request` | Invalid request |
| `401 Unauthorized` | Authentication required or invalid |
| `403 Forbidden` | Operation not permitted |
| `404 Not Found` | Resource not found or not accessible |
| `409 Conflict` | Resource conflict or duplicate operation |
| `422 Unprocessable Entity` | Business validation failure |
| `500 Internal Server Error` | Unexpected server error |

# 13. Standard Error Response

All API errors must follow a consistent JSON structure.

Example:

```json
{
  "timestamp": "2026-12-01T20:00:00-03:00",
  "status": 400,
  "error": "Bad Request",
  "message": "Invalid request data",
  "path": "/api/v1/transactions"
}
```

Error messages must be clear and must not expose sensitive system information.

# 14. Data Validation

All API requests must validate:

- Required fields.
- Valid data types.
- Positive monetary amounts.
- Valid dates.
- Existing accounts.
- Existing categories.
- Authenticated user ownership.
- Resource permissions.
- Valid transaction types.
- Valid transaction statuses.
- Category and transaction type compatibility.
- Valid account types.
- Credit card account requirements.
- Invoice ownership.
- Invoice billing periods.
- Payment eligibility.
- Duplicate payment prevention.

Invalid requests must return appropriate HTTP status codes and descriptive error messages.

# 15. ChatGPT and MCP Integration

FinanceControl will provide an MCP server to connect ChatGPT with the backend API.

The MCP server must communicate with the same REST API used by the web frontend.

It must not access the database directly or implement independent financial business rules.

Planned MCP operations:
- Register income.
- Register expenses.
- Register credit card purchases.
- List pending bills.
- List credit card invoices.
- Retrieve available balances.
- Retrieve outstanding credit card balances.
- Generate monthly reports.
- Register payments after the payment system is implemented.

ChatGPT must not invent financial values or claim that an operation succeeded before receiving confirmation from the backend.

Ambiguous financial requests must be clarified before execution.

# 16. Required Database Improvements

The following features require additional database support before implementation:

| Feature | Required Database Changes |
|---|---|
| Credit card configuration | Add `credit_limit`, `closing_day`, and `due_day`, or create a dedicated settings table |
| Automatic invoice cycles | Persisted closing-day and due-day configuration |
| One invoice per purchase | Unique constraint on `invoice_transactions.transaction_id`, if this is the intended business rule |
| Standard bill payments | Create a `bill_payments` table |
| Credit card invoice payments | Create an `invoice_payments` or settlement table |
| Payment history | Store payment date, payment account, amount, and associated settlement transaction |
| Status integrity | Make `transactions.status` and `bills.status` NOT NULL after checking existing data |

These changes must be implemented through controlled database migrations. Existing financial data must be preserved.

# 17. Backend Implementation Sequence

Recommended development order:

1. Create the Spring Boot project.
2. Configure the MySQL connection.
3. Implement JPA entities matching the seven existing tables.
4. Implement repositories.
5. Implement user registration and login.
6. Configure Spring Security and JWT.
7. Implement account management.
8. Implement category management.
9. Implement transaction management.
10. Implement standard bill management.
11. Implement invoice management.
12. Implement invoice and transaction associations.
13. Add the required payment and credit card configuration migrations.
14. Implement financial reports and account balances.
15. Develop the frontend.
16. Integrate the MCP server.

# 18. Project Status

**Current Status:** Database-Aligned API Specification — Version 1.1.

This document describes the seven existing database tables and defines the API behavior that can be implemented against the current schema.

Features requiring additional database structures are explicitly identified as pending migrations.

The API implementation, validation rules, authentication, financial calculations, and frontend integration will be developed in subsequent stages.

---

**FinanceControl**

*Building smarter financial solutions through technology and innovation.*