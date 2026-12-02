# FinanceControl — Development Roadmap

## 1. Project Overview

FinanceControl is a multi-user personal finance management platform integrated with ChatGPT.

The project combines a web dashboard, a Java backend, a MySQL database, and an MCP Server to provide intelligent financial management.

This roadmap defines the development stages, priorities, and expected deliverables throughout the project.

It also distinguishes completed database and documentation work from application features that still need to be implemented.

## 2. Development Phases

### Phase 1 — Planning and Documentation

**Status:** <u>Mostly Completed</u>

- [x] Define project objectives.
- [x] Define system architecture.
- [x] Define financial business rules.
- [x] Complete development roadmap.
- [x] Define initial database model.
- [x] Define API specifications.
- [ ] Create initial interface wireframes in Figma.
- [x] Document current database relationships and constraints.

**Completed milestone:** The MySQL database was created and tested using MySQL Workbench. The current database contains seven tables: `users`, `categories`, `accounts`, `transactions`, `bills`, `invoices`, and `invoice_transactions`.

**Expected result:** Technical and functional documentation ready to guide application development.

### Phase 2 — Backend Foundation

**Status:** Planned

Technologies:

- Java 21
- Spring Boot
- Maven
- Spring Security
- Spring Data JPA
- MySQL

Tasks:

- [ ] Initialize Spring Boot project.
- [ ] Configure application structure.
- [ ] Configure MySQL connection.
- [ ] Configure Spring Data JPA.
- [ ] Create database entities.
- [ ] Create repositories.
- [ ] Implement user registration.
- [ ] Implement password hashing.
- [ ] Implement authentication.
- [ ] Implement authorization.
- [ ] Implement JWT security.
- [ ] Create global exception handling.
- [ ] Implement API response standards.
- [ ] Configure environment variables.

**Expected result:** Secure and operational backend foundation connected to MySQL.

### Phase 3 — Financial Management

**Status:** Planned

Tasks:

- [ ] Create income management.
- [ ] Create expense management.
- [ ] Implement automatic balance calculation.
- [ ] Implement financial category management.
- [ ] Create account management.
- [ ] Create regular bill management.
- [ ] Implement bill payment persistence.
- [ ] Implement recurring bills.
- [ ] Create transaction history.
- [ ] Implement account transfers.
- [ ] Implement credit card management.
- [ ] Implement credit card invoice management.
- [ ] Associate transactions with credit card invoices.
- [ ] Implement credit card invoice payment persistence.
- [ ] Validate financial operations and ownership rules.

**Important implementation requirements:**

- Financial records must always belong to the authenticated user.
- Transactions must reference accounts and categories belonging to the same user.
- Credit card invoices must be associated with valid credit card accounts.
- Invoice-linked transactions must respect the invoice period and account ownership.
- Credit card invoice payments must not create duplicate expenses for purchases already recorded.
- Payment operations must be auditable and protected against duplicate processing.

**Expected result:** Functional financial management API with consistent financial calculations and validated business rules.

### Phase 4 — Web Dashboard

**Status:** Planned

Technologies:

- HTML5
- CSS3
- JavaScript
- Chart.js

Tasks:

- [ ] Create login page.
- [ ] Create registration page.
- [ ] Develop dashboard layout.
- [ ] Display income and expenses.
- [ ] Display available balance.
- [ ] Create transaction registration forms.
- [ ] Create account management interface.
- [ ] Create bill management interface.
- [ ] Create credit card invoice interface.
- [ ] Develop financial charts.
- [ ] Implement API integration.
- [ ] Implement authentication handling.
- [ ] Make the interface responsive.

**Expected result:** Functional web-based financial management system.

### Phase 5 — ChatGPT Integration

**Status:** Planned

Technologies:

- TypeScript
- Model Context Protocol (MCP)
- ChatGPT Apps SDK

Tasks:

- [ ] Initialize MCP Server.
- [ ] Configure backend communication.
- [ ] Implement secure account linking and authorization.
- [ ] Create income registration tool.
- [ ] Create expense registration tool.
- [ ] Create bill registration tool.
- [ ] Create bill payment tool.
- [ ] Create pending bills consultation tool.
- [ ] Create balance consultation tool.
- [ ] Create monthly report tool.
- [ ] Create credit card invoice consultation tool.
- [ ] Test natural language interactions.
- [ ] Validate user authorization for MCP operations.

**Expected result:** FinanceControl assistant available through ChatGPT, using the Java backend as its financial data source.

### Phase 6 — Testing and Security

**Status:** Planned

Tasks:

- [ ] Test user registration.
- [ ] Test user authentication.
- [ ] Test authorization and access control.
- [ ] Test financial calculations.
- [ ] Test transaction registration.
- [ ] Test bill payment operations.
- [ ] Test credit card invoice calculations.
- [ ] Test invoice payment operations.
- [ ] Test user data isolation.
- [ ] Test API endpoints.
- [ ] Test MCP integration.
- [ ] Implement automated tests.
- [ ] Review application security.
- [ ] Validate database consistency.
- [ ] Test duplicate payment prevention.
- [ ] Test error handling.

**Expected result:** Reliable, secure, and validated application.

### Phase 7 — Deployment and Publication

**Status:** Planned

Tasks:

- [ ] Configure production environment.
- [ ] Deploy backend.
- [ ] Deploy frontend.
- [ ] Configure production database.
- [ ] Configure HTTPS.
- [ ] Configure environment variables and secrets.
- [ ] Configure MCP deployment.
- [ ] Prepare application documentation.
- [ ] Configure production logging and monitoring.
- [ ] Publish project on GitHub.

**Expected result:** FinanceControl available in a production environment.

## 3. Minimum Viable Product (MVP)

The first public version will focus on essential financial management.

MVP features:

- User registration and authentication.
- Income registration.
- Expense registration.
- Account management.
- Bill registration and payment.
- Automatic balance calculation.
- Transaction history.
- Web dashboard.
- Monthly financial summary.
- ChatGPT financial assistant.
- Multi-user data isolation.

Credit card invoice management can be included in the initial release once its business rules and payment workflows are fully implemented and tested.

## 4. Future Improvements

After the MVP, the project may include:

- Financial goals.
- Budget planning.
- Spending alerts.
- Advanced financial analytics.
- Automated recurring transaction generation.
- Exportable financial reports.
- Notifications and reminders.
- Advanced AI financial insights.
- Additional integrations.
- Financial forecasting.

## 5. Development Priorities

| Priority | Component |
|---|---|
| High | Backend foundation |
| High | Authentication and security |
| High | Database integration |
| High | Income and expense management |
| High | Financial calculations |
| High | Bill management |
| Medium | Credit card invoice management |
| Medium | Web dashboard |
| Medium | ChatGPT integration |
| Medium | Financial reports |
| Low | Advanced analytics |
| Low | Additional integrations |

## 6. Definition of Done

A feature is considered complete when:

- Its functionality has been implemented.
- Input data is validated.
- Business rules are respected.
- Relevant automated tests have passed.
- User permissions are verified.
- Database consistency is maintained.
- Documentation has been updated.
- Changes have been committed to GitHub.

A database table or relationship alone does not mean that its corresponding application feature is complete. Backend logic, validation, and tests must also be implemented.

## 7. Project Status

**Current Stage:** Phase 1 — Planning and Documentation (Mostly Completed).

### Completed Milestones

- [x] Project objectives defined.
- [x] System architecture documented.
- [x] Financial business rules documented.
- [x] Development roadmap established.
- [x] API specifications documented.
- [x] Initial MySQL database created and tested.
- [x] Seven database tables implemented.
- [x] Financial ownership relationships and foreign key constraints configured.
- [x] Credit card invoice database structure implemented.
- [x] Invoice-transaction association implemented.

### Next Milestones

- [ ] Create initial interface wireframes in Figma.
- [ ] Initialize Java backend with Spring Boot.
- [ ] Configure MySQL integration.
- [ ] Implement JPA entities and repositories.
- [ ] Implement user registration and authentication.
- [ ] Develop the first REST API endpoints.

**Development Approach:** Incremental development with version control, modular architecture, documented business rules, and continuous testing.

---

**FinanceControl**

*Building smarter financial solutions through technology and innovation.* 🚀