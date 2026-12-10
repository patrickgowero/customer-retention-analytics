Copilot Instructions
This repository contains SQL assets for a Customer Retention Analytics solution.

When generating code, Copilot must follow these standards:

Naming Conventions
Tables
Use PascalCase.

Examples:

Customer
Policy
Product
Columns
Use PascalCase.

Examples:

CustomerID
PolicyID
MonthlyPremium
InceptionDate
LoyaltyEligible
SQL Standards
SQL keywords must be uppercase.
Use explicit column names.
Avoid SELECT *.
Use aliases for joins.
Include comments for all database objects.
Business Rules
Customers with tenure greater than 5 years qualify for a loyalty discount.
Loyalty discount percentage is 25%.
Policy status values are:
Active
Lapsed
Cancelled
Premiums cannot be negative.
Dates must use YYYY-MM-DD format.
Expected Behaviour
When generating SQL:
1. Follow naming conventions.
2. Follow business rules.
3. Produce production-quality SQL.
4. Use clear formatting.
Prefer readability and maintainability.