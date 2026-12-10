-- Create a view that identifies active customers who have been customers for more than 2 years and are eligible for a loyalty discount.
CREATE VIEW vw_loyalty_discount_eligibility AS
SELECT
    CustomerID,
    CustomerName,
    InceptionDate,
    MonthlyPremium,
    CASE
        WHEN CURRENT_DATE - InceptionDate > INTERVAL '5 years' THEN 'Y'
        ELSE 'N'
    END AS LoyaltyEligible,
    CASE
        WHEN CURRENT_DATE - InceptionDate > INTERVAL '5 years'
            THEN ROUND(MonthlyPremium * 0.25, 2)
        ELSE 0
    END AS DiscountAmount,
    CASE
        WHEN CURRENT_DATE - InceptionDate > INTERVAL '5 years'
            THEN ROUND(MonthlyPremium * 0.75, 2)
        ELSE MonthlyPremium
    END AS DiscountedPremium
FROM CustomerPolicies
WHERE PolicyStatus = 'ACTIVE';