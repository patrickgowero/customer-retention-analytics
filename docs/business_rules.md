Customer Retention Analytics Business Rules
Naming Standards
Tables
Use PascalCase.

Examples:

Customer
Policy
Product
Views
Use lowercase with vw_ prefix.

Examples:

vw_customer_tenure
vw_loyalty_discount
Stored Procedures
Use lowercase with usp_ prefix.

Examples:

usp_calculate_discount
usp_retention_summary
Columns
Use PascalCase with no spaces.

Examples:

CustomerID
PolicyID
MonthlyPremium
InceptionDate
LoyaltyEligible
Business Rules
1. Customers with tenure greater than 2 years qualify for loyalty discounts.
2.Loyalty discount percentage is 15%.
3.Premium values must never be negative.
4.Policy status must be one of:
   -Active
   -Lapsed
   -Cancelled
5. Dates must use ISO format: YYYY-MM-DD

SQL Standards
1. SQL keywords must be uppercase.
2. Table aliases must be used for joins.
3. Avoid SELECT * in production queries.
4. Use explicit column names.
5. Every object must include a header comment.