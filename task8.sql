-- Correlation between Vendor CreditRating and Total Transaction Amount

SELECT 
    v."CreditRating",
    COUNT(poh."PurchaseOrderID") AS "TransactionCount",
    ROUND(SUM(poh."TotalDue")::numeric, 2) AS "TotalMonetaryAmount",
    ROUND(AVG(poh."TotalDue")::numeric, 2) AS "AverageOrderValue"
FROM public.vendor v
JOIN public.purchaseorderheader poh ON v."VendorID" = poh."VendorID"
GROUP BY v."CreditRating"
ORDER BY v."CreditRating" ASC;