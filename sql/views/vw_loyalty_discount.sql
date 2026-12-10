-- Create a view that identifies customers eligible for loyalty discount
CREATE VIEW vw_loyalty_discount AS
SELECT
    CustomerID,
    CustomerName,
    InceptionDate,
    MonthlyPremium,
    CASE
        WHEN CURRENT_DATE - InceptionDate > INTERVAL '2 years' THEN 'Y'
        ELSE 'N'
    END AS LoyaltyEligible,
    CASE
        WHEN CURRENT_DATE - InceptionDate > INTERVAL '2 years'
            THEN ROUND(MonthlyPremium * 0.15, 2)
        ELSE 0
    END AS DiscountAmount,
    CASE
        WHEN CURRENT_DATE - InceptionDate > INTERVAL '2 years'
            THEN ROUND(MonthlyPremium * 0.85, 2)
        ELSE MonthlyPremium
    END AS DiscountedPremium
FROM CustomerPolicies
WHERE PolicyStatus = 'ACTIVE';