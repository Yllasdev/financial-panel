# FinanceControl — System Architecture

## 1. Overview

FinanceControl is a multi-user personal finance management platform designed to combine artificial intelligence, financial management, and web technologies.

The platform is planned to provide two main access channels:

- **ChatGPT Integration:** Users will be able to manage their finances through natural language conversations.
- **Web Dashboard:** Users will be able to access a dedicated web application to manage and visualize their financial information.

Both channels will communicate with a centralized backend, ensuring consistent financial data, business rules, and user-specific access control.

**Current Implementation Status:**
- MySQL database created and tested.
- Seven database tables implemented.
- Primary keys, foreign keys, and composite ownership constraints configured.
- Credit card invoice structure implemented.
- Backend, frontend, and MCP integration are still under development.

## 2. System Architecture

The system is designed around four main layers.

### 2.1. Frontend Layer

Planned technologies:
- HTML5
- CSS3
- JavaScript
- Chart.js

Responsibilities:
- Display financial information.
- Provide user authentication.
- Register income and expenses.
- Manage bills and payments.
- Manage credit card invoices.
- Display financial charts.
- Communicate with the backend REST API.

**Status:** Planned.

### 2.2. ChatGPT Integration Layer

Planned technologies:
- TypeScript
- Model Context Protocol (MCP)

Responsibilities:
- Receive requests from ChatGPT.
- Expose financial tools to ChatGPT.
- Interpret and structure financial commands.
- Communicate with the backend REST API.
- Return structured results to the assistant.

The MCP Server will act as an integration layer between ChatGPT and the FinanceControl backend. Financial business rules will remain centralized in the Java backend.

**Status:** Planned.

### 2.3. Backend Layer

Planned technologies:
- Java 21
- Spring Boot
- Spring Data JPA
- Spring Security
- Maven

Responsibilities:
- Manage business logic.
- Authenticate and authorize users.
- Process financial transactions.
- Calculate balances.
- Manage bills and recurring expenses.
- Manage credit card invoices.
- Validate incoming data.
- Provide REST API endpoints.
- Enforce user-specific data access.
- Communicate with the database.

**Status:** Planned.

### 2.4. Database Layer

Technology:
- MySQL

Database: `finance_tracker`

Current implemented tables:

| Table | Responsibility |
|---|---|
| `users` | Stores user information and authentication data. |
| `categories` | Organizes income and expense categories. |
| `accounts` | Stores users' financial accounts. |
| `transactions` | Stores income and expense transactions. |
| `bills` | Manages regular bills and due dates. |
| `invoices` | Stores credit card invoice periods and financial information. |
| `invoice_transactions` | Associates transactions with credit card invoices. |

Database responsibilities:
- Store user information.
- Store financial accounts.
- Store income and expense transactions.
- Store regular bills and due dates.
- Store credit card invoices.
- Associate transactions with invoices.
- Maintain user-specific financial relationships.
- Enforce referential integrity through database constraints.

**Current implementation status:**

The seven-table database structure has been created and tested using MySQL Workbench.

Composite foreign keys are used in important financial relationships to help prevent records belonging to different users from being associated.

The database does not yet include dedicated payment tables for bill payments and credit card invoice settlements. Additional credit card configuration fields, such as credit limits and billing cycle days, also require implementation.

## 3. Communication Flow

The following flows describe the planned system behavior.

### 3.1. ChatGPT Flow

1. The user sends a financial command to ChatGPT.
2. ChatGPT identifies the intended operation.
3. ChatGPT invokes the appropriate MCP tool.
4. The MCP Server validates the request structure.
5. The MCP Server communicates with the backend REST API.
6. The backend authenticates the user and validates the operation.
7. The financial service applies the business rules.
8. The repository layer communicates with MySQL.
9. The backend returns the operation result.
10. The MCP Server returns the structured response to ChatGPT.
11. ChatGPT presents the result to the user.

### 3.2. Web Dashboard Flow

1. The user accesses the web application.
2. The user authenticates.
3. The frontend sends a request to the backend API.
4. The backend validates authentication and authorization.
5. The financial service processes the request.
6. The repository retrieves or modifies the appropriate records in MySQL.
7. The backend returns the response.
8. The frontend displays the financial information.

## 4. System Architecture Diagram

The diagram represents the planned architecture, not the current implementation.

```mermaid
flowchart TD
    U[User]

    U --> C[ChatGPT]
    U --> W[Web Dashboard]

    C --> MCP[MCP Server - TypeScript]
    W --> API[Spring Boot REST API]

    MCP --> API

    API --> AUTH[Authentication and Authorization]
    AUTH --> CTRL[Controllers]
    CTRL --> SVC[Financial Services]
    SVC --> REPO[Repositories]

    REPO --> DB[(MySQL Database)]

    DB --> REPO
    REPO --> SVC
    SVC --> CTRL
    CTRL --> API

    API --> MCP
    API --> W
    MCP --> C
```

## 5. Backend Organization

Planned backend structure:

```text
backend/
└── src/main/java/com/financecontrol/
    │
    ├── controller/
    ├── service/
    ├── repository/
    ├── model/
    ├── dto/
    ├── security/
    ├── config/
    └── FinanceControlApplication.java
```

Responsibilities:

| Component | Responsibility |
|---|---|
| Controller | Handle HTTP requests and API responses. |
| Service | Execute business rules and financial operations. |
| Repository | Access and persist database records. |
| Model | Represent database entities. |
| DTO | Transfer structured data between application layers. |
| Security | Manage authentication and authorization. |
| Config | Manage application configuration. |

The backend will be responsible for enforcing financial business rules, including account ownership, transaction validation, invoice association, and payment processing.

## 6. MCP Server Organization

Planned MCP Server structure:

```text
mcp-server/
└── src/
    ├── tools/
    ├── services/
    ├── config/
    └── index.ts
```

The MCP Server is expected to expose tools such as:

- `register_income`
- `register_expense`
- `register_bill`
- `list_pending_bills`
- `get_balance`
- `get_monthly_report`
- `create_recurring_bill`
- `list_credit_card_invoices`
- `get_invoice_details`

Additional payment-related tools will be implemented after the backend and database support the corresponding payment workflows.

The MCP Server will not implement financial business rules independently. It will communicate with the Java backend through the REST API.

## 7. Multi-User Architecture

FinanceControl is designed to support multiple users.

Each financial record must be associated with an authenticated user.

Security requirements:

- Individual user authentication.
- User-specific data access.
- Authorization on every protected operation.
- Secure account linking between ChatGPT and FinanceControl.
- Protected API endpoints.
- Input validation.
- Activity logging.
- Prevention of unauthorized cross-user data access.

The current database includes ownership relationships and composite foreign key constraints.

These constraints help ensure that financial records such as transactions, bills, and invoices reference accounts and categories belonging to the same user.

The backend must also validate ownership before performing any financial operation. Database constraints alone do not replace application-level authorization.

ChatGPT integration is planned to use an appropriate OAuth authorization and account-linking flow.

**Implementation status:**
- Database-level ownership relationships: Implemented.
- Backend authentication: Not implemented.
- Backend authorization: Not implemented.
- ChatGPT account linking: Planned.
- JWT security: Planned.

## 8. Main Financial Modules

| Module | Description | Current Status |
|---|---|---|
| Users | User account information | Database implemented |
| Accounts | Financial account management | Database implemented |
| Categories | Income and expense categorization | Database implemented |
| Income | Income registration | Database structure supports transactions |
| Expenses | Expense registration | Database structure supports transactions |
| Bills | Regular bill management | Database implemented |
| Payments | Payment records and settlement workflows | Planned |
| Recurring Bills | Recurring financial obligations | Planned |
| Transfers | Transfers between accounts | Planned |
| Credit Card Invoices | Credit card billing periods | Database implemented |
| Invoice Transactions | Association between transactions and invoices | Database implemented |
| Reports | Financial summaries and analytics | Planned |
| Dashboard | Financial visualization | Planned |

### 8.1. Credit Card Invoice Rules

The database includes the `invoices` and `invoice_transactions` tables.

The backend must enforce the following business rules:

- An invoice must belong to a valid user account.
- The associated account must be a credit card account.
- Invoice-linked transactions must be expenses.
- Linked transactions must belong to the same user and credit card account.
- Transaction dates must be compatible with the invoice billing period.
- Duplicate invoice-transaction associations must be prevented.

The database currently enforces user ownership and prevents duplicate invoice-transaction pairs.

Some of the additional business rules above still require backend validation.

### 8.2. Payment Rules and Limitations

Bill payments and credit card invoice settlements are separate financial operations.

The system must avoid recording a credit card invoice payment as a second expense when the original credit card purchases have already been recorded as expenses.

Dedicated payment persistence structures are still required before these workflows can be considered implemented.

## 9. Development Principles

- Separation of responsibilities.
- Reusable business services.
- Secure data management.
- Consistent API responses.
- Input validation.
- Modular development.
- Database referential integrity.
- User-specific data isolation.
- Version control using Git.
- Automated testing.
- Centralized financial business rules.

## 10. Project Status

**Status:** Database Foundation Completed — Application Development Pending.

### Implemented

- [x] Initial system architecture documented.
- [x] MySQL database created.
- [x] Seven database tables implemented.
- [x] User, account, and category relationships configured.
- [x] Transaction ownership constraints implemented.
- [x] Bill ownership constraints implemented.
- [x] Credit card invoice structure implemented.
- [x] Invoice-transaction association implemented.
- [x] Database foreign keys and relationships verified in MySQL Workbench.

### Planned

- [ ] Backend development with Java 21 and Spring Boot.
- [ ] MySQL integration with Spring Data JPA.
- [ ] REST API implementation.
- [ ] Authentication and authorization with Spring Security.
- [ ] JWT implementation.
- [ ] Financial business logic and validations.
- [ ] Bill and invoice payment persistence.
- [ ] Credit card configuration.
- [ ] Frontend development.
- [ ] ChatGPT integration using MCP.
- [ ] Automated testing.
- [ ] Financial reports and dashboard calculations.

This document defines the current technical architecture of FinanceControl, distinguishing implemented database structures from planned application functionality.

The architecture may evolve as the project progresses and new requirements are identified.

---

**FinanceControl**

*Building smarter financial solutions through technology and innovation.*