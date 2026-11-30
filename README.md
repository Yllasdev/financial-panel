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

### ChatGPT Integration

- [ ] FinanceControl assistant inside ChatGPT
- [ ] Natural language transaction registration
- [ ] Income and expense identification
- [ ] Bill payment registration
- [ ] Financial balance consultation
- [ ] Monthly financial reports
- [ ] Pending bills consultation
- [ ] MCP integration

### Web Dashboard

- [ ] User registration and authentication
- [ ] Financial dashboard
- [ ] Income and expense overview
- [ ] Interactive financial charts
- [ ] Monthly financial summary
- [ ] Transaction management
- [ ] Bill management
- [ ] Responsive interface

### Security and Data Management

- [ ] Multi-user architecture
- [ ] Individual financial data isolation
- [ ] Secure authentication
- [ ] Data validation
- [x] Initial database schema created and tested
- [ ] Database integration with backend
- [ ] Activity and transaction history

## 🛠️ Technologies

| Technology | Purpose |
|---|---|
| Java | Backend development |
| Spring Boot | Backend framework and REST API |
| TypeScript | MCP Server development |
| MCP | ChatGPT integration |
| HTML5 | Web structure |
| CSS3 | Styling and layout |
| JavaScript | Frontend functionality |
| Chart.js | Financial data visualization |
| MySQL | Database management |
| Maven | Java dependency management |
| Git & GitHub | Version control |

## 🧠 System Architecture

FinanceControl is planned around a centralized backend architecture with two access channels.

### 1. ChatGPT Integration

Users will be able to interact with the FinanceControl assistant using natural language.

Examples:

- "I received R$ 2,500 today."
- "I paid my internet bill."
- "How much did I spend this month?"
- "Show my pending bills."

The assistant will interpret user requests and communicate with the FinanceControl backend through MCP tools.

### 2. Web Application

The web application will provide a dedicated dashboard where users can:

- Visualize financial information.
- Register income and expenses.
- Manage bills and payments.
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

### 4. Database

MySQL is used to store financial information, user accounts, transactions, categories, and bills.

The initial database schema has been created and successfully tested using MySQL Workbench.

The database currently contains five tables:

- `users` — Stores user information.
- `categories` — Organizes income and expense categories.
- `accounts` — Stores users' financial accounts.
- `transactions` — Stores financial transactions.
- `bills` — Manages bills and due dates.

The schema includes primary keys, foreign keys, data types, and relationships between tables.

**Current status:** The initial database structure is ready. Backend integration and application-level database operations are still under development.

## 📊 Dashboard

The dashboard will provide a complete overview of personal finances, including:

- Total income
- Total expenses
- Available balance
- Paid bills
- Pending bills
- Monthly financial overview
- Spending distribution by category
- Transaction history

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

The initial MySQL database schema is available in the `schema.sql` file.

You can execute the script using MySQL Workbench to create the database and its initial tables.

### 4. Backend Development

The backend will be developed using Java and Spring Boot.

Backend execution instructions will be added after the application and its dependencies are implemented.

### 5. MCP Server Development

The MCP Server will be developed using TypeScript to connect ChatGPT with the FinanceControl backend.

Execution instructions will be added when the MCP implementation is ready.

### 6. Frontend Development

The frontend will use HTML, CSS, and JavaScript to provide the financial dashboard.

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

## 📌 Project Status

`In Development`

### Completed

- [x] Project concept and objectives defined.
- [x] Initial system architecture documented.
- [x] Initial business rules documented.
- [x] MySQL database schema created.
- [x] Five initial database tables created and tested.

### Next Steps

- [ ] Implement Java backend with Spring Boot.
- [ ] Connect backend to MySQL.
- [ ] Develop REST API endpoints.
- [ ] Implement user authentication.
- [ ] Develop the web dashboard.
- [ ] Integrate ChatGPT through MCP.
- [ ] Implement financial management features.

This project is being developed as part of my Software Engineering journey, focusing on Java programming, backend development, frontend development, artificial intelligence integration, API architecture, database management, and practical problem-solving.

## 👨‍💻 Author

**Nickolas Francis**

Software Engineering Student | Software Development | Java | Technology | Data Analysis

- GitHub: [Yllasdev](https://github.com/Yllasdev)
- LinkedIn: [Yllasdev](https://www.linkedin.com/in/Yllasdev)

---

*Building smarter financial solutions through technology, artificial intelligence, and innovation.* 🚀