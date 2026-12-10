-- Create a view that identifies active customers with a monthly premium greater than 1000 and calculates retention risk
CREATE VIEW vw_high_value_customers AS
SELECT
    CustomerID,
    CustomerName,
    InceptionDate,
    MonthlyPremium,
    CASE
        WHEN CURRENT_DATE - InceptionDate > INTERVAL '3 years' THEN 'Low'
        WHEN CURRENT_DATE - InceptionDate BETWEEN INTERVAL '1 year' AND INTERVAL '3 years' THEN 'Medium'
        ELSE 'High'
    END AS RetentionRisk
FROM CustomerPolicies
WHERE PolicyStatus = 'ACTIVE' AND MonthlyPremium > 1000;
