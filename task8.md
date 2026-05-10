- Investigate if and how vendor's CreditRating correlates with the total monetary
amount of transactions (see PurchaseOrders) with that vendor.:

The results show that vendors with CreditRating = 1 account for the largest share of total transaction value and the highest transaction count. This suggests that most purchasing volume is concentrated among the most highly rated vendors. However, the relationship is not strictly monotonic across all ratings: vendors with ratings 4 and 5 have much smaller transaction counts but much higher average order values, which indicates that low-rated vendors may be used only for a few large, specialized purchases. Overall, the data suggests a preference for highly rated vendors in routine procurement, rather than a simple linear correlation between credit rating and total spend.

| CreditRating | TransactionCount | TotalMonetaryAmount | AverageOrderValue |
|--------------|-----------------:|--------------------:|-------------------:|
| 1 | 3088 | 54509172.86 | 17651.93 |
| 2 | 456 | 6147041.40 | 13480.35 |
| 3 | 355 | 2796270.64 | 7876.82 |
| 4 | 51 | 2593901.31 | 50860.81 |
| 5 | 50 | 2052173.62 | 41043.47 |