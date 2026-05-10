-- Date with the largest exchange rate change (USD to CAD)

WITH usd_cad_rates AS (
    SELECT 
        "CurrencyRateDate", 
        "EndOfDayRate"
    FROM public.currencyrate
    WHERE "FromCurrencyCode" = 'USD' AND "ToCurrencyCode" = 'CAD'
),
rate_changes AS (
    SELECT 
        "CurrencyRateDate",
        "EndOfDayRate",
        ABS("EndOfDayRate" - LAG("EndOfDayRate") OVER (ORDER BY "CurrencyRateDate")) AS rate_diff
    FROM usd_cad_rates
)
SELECT 
    "CurrencyRateDate"::date AS "ChangeDate", 
    "EndOfDayRate",
    rate_diff AS "MaxAbsoluteChange"
FROM rate_changes
WHERE rate_diff IS NOT NULL
ORDER BY rate_diff DESC
LIMIT 1;