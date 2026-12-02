# 💰 FinanceControl

**Smart Personal Finance Management System with ChatGPT Integration.**

FinanceControl is a multi-user personal finance management platform designed to help people organize their financial lives through an AI-powered assistant integrated with ChatGPT and a dedicated web dashboard.

Users will be able to manage income, expenses, bills, payments, and financial information using natural language through ChatGPT or directly through the web application.

The platform combines artificial intelligence, financial management, and software engineering to provide a simple, intelligent, and efficient financial experience.

## 🎯 Project Goals

- Simplify personal financial management.
- Allow users to manage finances through ChatGPT.
- Provide a dedicated web dashboard.
- Organize income, expenses, and payments.
- Monitor financial balances and monthly activity.
- Automate financial calculations and reports.
- Support multiple users with individual financial accounts.
- Improve financial planning and organization.

## 🚀 Planned Features

### Financial Management

- [ ] Income registration
- [ ] Expense registration
- [ ] Automatic balance calculation
- [ ] Bill registration
- [ ] Paid and pending bills management
- [ ] Recurring bills
- [ ] Financial transfers
- [ ] Expense categorization
- [ ] Transaction history
- [ ] Credit card management
- [ ] Credit card invoice management
- [ ] Invoice transaction tracking
- [ ] Invoice payment management

### ChatGPT Integration

- [ ] FinanceControl assistant inside ChatGPT
- [ ] Natural language transaction registration
- [ ] Income and expense identification
- [ ] Bill payment registration
- [ ] Financial balance consultation
- [ ] Monthly financial reports
- [ ] Pending bills consultation
- [ ] Credit card invoice consultation
- [ ] MCP integration

### Web Dashboard

- [ ] User registration and authentication
- [ ] Financial dashboard
- [ ] Income and expense overview
- [ ] Interactive financial charts
- [ ] Monthly financial summary
- [ ] Transaction management
- [ ] Bill management
- [ ] Credit card invoice management
- [ ] Responsive interface

### Security and Data Management

- [ ] Multi-user architecture
- [x] Initial database schema created and tested
- [x] User-specific financial data relationships implemented
- [x] Database foreign key constraints configured
- [ ] Backend authentication and authorization
- [ ] Secure authentication with JWT
- [ ] Database integration with backend
- [ ] Application-level data validation
- [ ] Activity and transaction history

## 🛠️ Technologies

| Technology | Purpose |
|---|---|
| Java 21 | Backend development |
| Spring Boot | Backend framework and REST API |
| Spring Security | Authentication and authorization |
| Spring Data JPA | Database persistence |
| Maven | Java dependency management |
| TypeScript | MCP Server development |
| MCP | ChatGPT integration |
| HTML5 | Web structure |
| CSS3 | Styling and layout |
| JavaScript | Frontend functionality |
| Chart.js | Financial data visualization |
| MySQL | Database management |
| Git & GitHub | Version control |

## 🧠 System Architecture

FinanceControl is planned around a centralized backend architecture with two main access channels.

### 1. ChatGPT Integration

Users will be able to interact with the FinanceControl assistant using natural language.

Examples:

- "I received R$ 2,500 today."
- "I paid my internet bill."
- "How much did I spend this month?"
- "Show my pending bills."
- "How much is my credit card invoice?"

The assistant will interpret user requests and communicate with the FinanceControl backend through MCP tools.

The MCP server will act as an integration layer between ChatGPT and the FinanceControl REST API.

### 2. Web Application

The web application will provide a dedicated dashboard where users can:

- Visualize financial information.
- Register income and expenses.
- Manage bills and payments.
- Manage credit card invoices.
- Analyze financial charts.
- Access transaction history.
- Monitor monthly financial activity.

### 3. Backend

The Java backend will be responsible for:

- Business logic.
- Financial calculations.
- User authentication and authorization.
- Transaction processing.
- Data validation.
- Database communication.
- API management.
- Financial data isolation.
- Integration with the MCP server.

### 4. Database

MySQL is used to store user information and financial records.

The initial database schema has been created and tested using MySQL Workbench. It has also been extended with additional structures and relationships to support credit card invoices and stronger user data isolation.

The current database contains **seven tables**:

| Table | Purpose |
|---|---|
| `users` | Stores user information and authentication data. |
| `accounts` | Stores users' financial accounts, including account types. |
| `categories` | Organizes income and expense categories. |
| `transactions` | Stores income and expense transactions. |
| `bills` | Manages regular bills and due dates. |
| `invoices` | Stores credit card billing periods and invoice information. |
| `invoice_transactions` | Associates financial transactions with credit card invoices. |

The database includes:

- Primary keys and foreign keys.
- Relationships between financial records.
- Composite foreign keys to enforce user ownership.
- Unique constraints to prevent duplicate invoice-transaction associations.
- Data types and constraints for financial information.

**Data isolation:** Transactions, bills, accounts, categories, and invoices are structured to maintain relationships with their respective users. Composite foreign keys help prevent records belonging to different users from being associated.

**Current limitations:** Some business rules still require backend validation. The database does not yet contain dedicated payment tables for bills and credit card invoices. Credit card configuration fields, such as credit limits and billing cycle days, also require additional database development.

**Current status:** The seven-table database structure has been created and tested. Backend integration and application-level database operations are still under development.

## 📊 Dashboard

The dashboard will provide a complete overview of personal finances, including:

- Total income.
- Total expenses.
- Available balance.
- Paid bills.
- Pending bills.
- Credit card invoices.
- Monthly financial overview.
- Spending distribution by category.
- Transaction history.

Financial balances and reports will be calculated using transaction and account data from the database.

## 📁 Project Structure

```text
finance-control/
│
├── backend/
│   ├── src/
│   │   └── main/
│   │       ├── java/
│   │       │   └── com/financecontrol/
│   │       │       ├── FinanceControlApplication.java
│   │       │       ├── controller/
│   │       │       ├── service/
│   │       │       ├── model/
│   │       │       ├── repository/
│   │       │       ├── dto/
│   │       │       ├── security/
│   │       │       └── config/
│   │       │
│   │       └── resources/
│   │           └── application.properties
│   │
│   └── pom.xml
│
├── mcp-server/
│   ├── src/
│   │   ├── index.ts
│   │   ├── tools/
│   │   ├── services/
│   │   └── config/
│   │
│   ├── package.json
│   └── tsconfig.json
│
├── frontend/
│   ├── index.html
│   ├── pages/
│   │   ├── transactions.html
│   │   ├── bills.html
│   │   └── reports.html
│   │
│   ├── css/
│   │   ├── style.css
│   │   └── dashboard.css
│   │
│   ├── js/
│   │   ├── main.js
│   │   ├── dashboard.js
│   │   ├── transactions.js
│   │   └── api.js
│   │
│   └── assets/
│       └── images/
│
├── docs/
│   ├── ARCHITECTURE.md
│   ├── BUSINESS_RULES.md
│   ├── DATABASE_SCHEMA.md
│   └── ROADMAP.md
│
├── schema.sql
├── .gitignore
└── README.md
```

*Note: This represents the planned project structure. Directories and files that have not yet been implemented will be created during development.*

## ⚙️ Development Setup

### 1. Clone this repository

```bash
git clone https://github.com/Yllasdev/finance-control.git
```

### 2. Open the project folder

```bash
cd finance-control
```

### 3. Database Setup

FinanceControl uses MySQL as its relational database management system.

The database schema is maintained in the project's SQL scripts.

The current database structure contains seven tables and includes relationships and constraints for financial data integrity.

**Important:** If you already have an existing `finance_tracker` database, do not execute an outdated initial schema script over it. Use the appropriate migration scripts to update an existing database without recreating or overwriting its tables.

### 4. Backend Development

The backend will be developed using Java 21 and Spring Boot.

Planned backend components include:

- Spring Web for REST API development.
- Spring Data JPA for database persistence.
- Spring Security for authentication and authorization.
- Maven for dependency management.
- JWT for token-based authentication.

Backend execution instructions will be added after the application and its dependencies are implemented.

### 5. MCP Server Development

The MCP Server will be developed using TypeScript.

It will connect ChatGPT with the FinanceControl backend through the REST API, allowing users to interact with their financial information using natural language.

Execution instructions will be added when the MCP implementation is ready.

### 6. Frontend Development

The frontend will use HTML, CSS, and JavaScript to provide the financial dashboard.

Chart.js will be used to visualize financial data and monthly activity.

Instructions for running the web application will be added as development progresses.

## 🔐 Security

FinanceControl is designed with a multi-user architecture.

Security principles include:

- Individual user authentication.
- User-specific financial records.
- Protected API endpoints.
- Input validation.
- Secure communication.
- Database access control.
- Separation of user data.
- Backend authorization.
- Secure password storage.

The database already includes ownership relationships and composite foreign key constraints to help prevent cross-user financial data associations.

Authentication, authorization, and API-level security will be implemented during backend development.

## 📌 Project Status

`In Development`

### Completed

- [x] Project concept and objectives defined.
- [x] Initial system architecture documented.
- [x] Initial business rules documented.
- [x] MySQL database created.
- [x] Seven database tables created and tested.
- [x] Financial account and category relationships implemented.
- [x] Transaction and bill ownership constraints implemented.
- [x] Credit card invoice structure created.
- [x] Invoice-transaction association structure created.
- [x] Database relationships and foreign keys verified.

### Next Steps

- [ ] Create the Java Spring Boot backend.
- [ ] Configure MySQL database connectivity.
- [ ] Implement JPA entities and repositories.
- [ ] Develop REST API endpoints.
- [ ] Implement user registration and authentication.
- [ ] Configure JWT security.
- [ ] Implement financial business rules and validations.
- [ ] Develop the web dashboard.
- [ ] Implement bill and invoice payment persistence.
- [ ] Integrate ChatGPT through MCP.
- [ ] Implement financial reports and balance calculations.

This project is being developed as part of my Software Engineering journey, focusing on Java programming, backend development, frontend development, artificial intelligence integration, API architecture, database management, and practical problem-solving.

## 👨‍💻 Author

**Nickolas Francis**

Software Engineering Student | Software Development | Java | Technology | Data Analysis

- GitHub: [Yllasdev](https://github.com/Yllasdev)
- LinkedIn: [Yllasdev](https://www.linkedin.com/in/Yllasdev)

---

*Building smarter financial solutions through technology, artificial intelligence, and innovation.* 🚀