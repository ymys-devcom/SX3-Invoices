CALL frGetPriceList2P({{ DateFrom }}, {{ DateTo }}, {{SellerID}}) /*, */
/*
SELECT
    PriceList2P.*,
    p_mpn.ProductName
FROM PriceList2P

-- Join strictly by MPN as requested, with GROUP BY to prevent duplicates
LEFT JOIN (
    SELECT 
        MPN, 
        MAX(Name) AS ProductName 
    FROM vw_products 
    WHERE MPN IS NOT NULL AND MPN != ''
    GROUP BY MPN
) p_mpn ON PriceList2P.ProductSKU = p_mpn.MPN

WHERE
    (
        ({{ DateFrom }} IS NULL AND {{ DateTo }} IS NULL)
        OR (
            -- Improved overlap predicate to handle independent boundaries
            ({{ DateFrom }} IS NULL OR PriceList2P.DateFrom IS NULL OR PriceList2P.DateFrom >= {{ DateFrom }})
            AND ({{ DateTo }} IS NULL OR PriceList2P.DateTo <= {{ DateTo }})
        )
    )
    AND (
        {{SellerID}} IS NULL
        OR PriceList2P.SellerID = {{SellerID}}
    )

ORDER BY PriceList2P.DateFrom DESC;
*/