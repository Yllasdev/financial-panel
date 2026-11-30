# FinanceControl — System Architecture

## 1. Overview

FinanceControl is a multi-user personal finance management platform designed to combine artificial intelligence, financial management, and web technologies.

The platform is planned to provide two access channels:

- **ChatGPT Integration:** Users will be able to manage their finances through natural language conversations.
- **Web Dashboard:** Users will be able to access a dedicated web application to manage and visualize their financial information.

Both channels will communicate with a centralized backend, ensuring consistent financial data and business rules.

**Current Implementation Status:**
- MySQL database created and tested.
- Initial database structure implemented with five tables.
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
- Display financial charts.
- Communicate with the backend API.

**Status:** Planned.

### 2.2. ChatGPT Integration Layer

Planned technologies:
- TypeScript
- Model Context Protocol (MCP)

Responsibilities:
- Receive requests from ChatGPT.
- Interpret financial commands through the AI assistant.
- Provide financial tools to ChatGPT.
- Communicate with the backend API.
- Return structured results to the assistant.

**Status:** Planned.

### 2.3. Backend Layer

Planned technologies:
- Java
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
- Validate incoming data.
- Provide REST API endpoints.
- Communicate with the database.

**Status:** Planned.

### 2.4. Database Layer

Technology:
- MySQL

Initial database: `finance_tracker`

Implemented tables:
- `users`
- `categories`
- `accounts`
- `transactions`
- `bills`

Responsibilities:
- Store user accounts.
- Store financial transactions.
- Store income and expenses.
- Store bills and payment records.
- Store categories.
- Maintain user-specific financial information.

**Status:** Initial database structure created and tested in MySQL Workbench.

## 3. Communication Flow

The following flows describe the planned system behavior.

### ChatGPT Flow

1. The user sends a financial command to ChatGPT.
2. ChatGPT identifies the intended operation.
3. ChatGPT invokes the appropriate MCP tool.
4. The MCP Server validates the request structure and communicates with the backend.
5. The backend authenticates the user and validates the operation.
6. The financial service processes the request.
7. MySQL stores the information.
8. The backend returns the result.
9. ChatGPT presents the confirmation to the user.

### Web Dashboard Flow

1. The user accesses the web application.
2. The user authenticates.
3. The frontend requests financial information.
4. The backend validates the session and permissions.
5. The backend retrieves information from MySQL.
6. The frontend displays the financial data.

## 4. System Architecture Diagram

The diagram represents the planned architecture, not the current implementation.

```mermaid
flowchart TD
    U[User]

    U --> C[ChatGPT]
    U --> W[Web Dashboard]

    C --> MCP[MCP Server]
    W --> API[Spring Boot REST API]

    MCP --> API

    API --> AUTH[Authentication and Authorization]
    AUTH --> SVC[Financial Services]

    SVC --> DB[(MySQL Database)]

    DB --> SVC
    SVC --> API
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
| Controller | Handle HTTP requests |
| Service | Execute business rules |
| Repository | Access database records |
| Model | Represent system entities |
| DTO | Transfer structured data |
| Security | Authentication and authorization |
| Config | Application configuration |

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
- `register_bill_payment`
- `list_pending_bills`
- `get_balance`
- `get_monthly_report`
- `create_recurring_bill`

The MCP Server will not implement financial business rules independently. It will communicate with the Java backend.

## 7. Multi-User Architecture

FinanceControl is designed to support multiple users.

Each financial record must be associated with an authenticated user.

Security requirements:

- Individual user authentication.
- User-specific data access.
- Authorization on every protected operation.
- Secure account linking between ChatGPT and FinanceControl.
- Protected API endpoints.
- Data validation.
- Activity logging.

The system must prevent users from accessing financial information belonging to other accounts.

ChatGPT integration is planned to use an appropriate OAuth authorization and account-linking flow.

**Implementation status:** Security and multi-user authorization requirements have not yet been implemented.

## 8. Main Financial Modules

| Module | Description |
|---|---|
| Users | Account management |
| Income | Income registration |
| Expenses | Expense registration |
| Bills | Bill management |
| Payments | Payment records |
| Recurring Bills | Recurring financial obligations |
| Transfers | Transfers between accounts |
| Categories | Financial categorization |
| Reports | Financial summaries |
| Dashboard | Financial visualization |

These modules represent the planned functional scope of the platform.

## 9. Development Principles

- Separation of responsibilities.
- Reusable business services.
- Secure data management.
- Consistent API responses.
- Data validation.
- Modular development.
- Version control using Git.
- Automated testing.

## 10. Project Status

**Status:** Architecture Planning

**Implemented:**
- Initial MySQL database created.
- Five database tables implemented.
- Database structure tested in MySQL Workbench.

**Planned:**
- Backend development with Java and Spring Boot.
- REST API implementation.
- Frontend development.
- ChatGPT integration using MCP.
- Authentication and authorization.
- Automated testing.

This document defines the initial technical architecture of FinanceControl.

The architecture may evolve as the project progresses and new requirements are identified.

---

**FinanceControl**

*Building smarter financial solutions through technology and innovation.*