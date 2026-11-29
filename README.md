# 💰 FinanceControl

**Smart Personal Finance Management System with ChatGPT Integration.**

FinanceControl is a multi-user personal finance management platform designed to help people organize their financial lives through an AI-powered assistant integrated with ChatGPT and a dedicated web dashboard.

Users can manage income, expenses, bills, payments, and financial information using natural language through ChatGPT or directly through the web application.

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
- [ ] Database persistence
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

FinanceControl uses a centralized backend architecture with two access channels.

### 1. ChatGPT Integration

Users interact with the FinanceControl assistant using natural language.

Examples:

- "I received R$ 2,500 today."
- "I paid my internet bill."
- "How much did I spend this month?"
- "Show my pending bills."

The assistant interprets user requests and communicates with the FinanceControl backend through MCP tools.

### 2. Web Application

The web application provides a dedicated dashboard where users can:

- Visualize financial information.
- Register income and expenses.
- Manage bills and payments.
- Analyze financial charts.
- Access transaction history.
- Monitor monthly financial activity.

### 3. Backend

The Java backend handles:

- Business logic.
- Financial calculations.
- User authentication and authorization.
- Transaction processing.
- Data validation.
- Database communication.
- API management.

### 4. Database

MySQL stores financial information, user accounts, transactions, categories, and bills.

Each user has an individual financial environment, ensuring data isolation.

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
│   │       │       │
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
│   │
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
│   └── ROADMAP.md
│
├── .gitignore
└── README.md
```

## ⚙️ How to Run

### 1. Clone this repository

```bash
git clone https://github.com/Yllasdev/finance-control.git
```

### 2. Open the project folder

```bash
cd finance-control
```

### 3. Run the Backend

Navigate to the backend directory:

```bash
cd backend
```

Start the Spring Boot application:

```bash
mvn spring-boot:run
```

### 4. Run the MCP Server

Navigate to the MCP Server directory:

```bash
cd mcp-server
```

Install dependencies:

```bash
npm install
```

Start the MCP Server using the configured development script:

```bash
npm run dev
```

### 5. Run the Frontend

Open the `frontend/index.html` file in your browser or configure a local development server.

**Note:** Database configuration, authentication, API integration, and MCP connection are required before all features become operational.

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

FinanceControl is currently in the planning and initial development stage.

This project is being developed as part of my Software Engineering journey, focusing on Java programming, backend development, frontend development, artificial intelligence integration, API architecture, database management, and practical problem-solving.

## 👨‍💻 Author

**Nickolas Francis**

Software Engineering Student | Software Development | Java | Technology | Data Analysis

- GitHub: [Yllasdev](https://github.com/Yllasdev)
- LinkedIn: [Yllasdev](https://www.linkedin.com/in/Yllasdev)

---

*Building smarter financial solutions through technology, artificial intelligence, and innovation.* 🚀