- determine the ratio of population per square mile for each country: 
query returned 239 rows, top 10 by pop_per_sq_mile:

| Name | Population | SurfaceArea | pop_per_sq_mile |
|------|------------:|-------------:|----------------:|
| Macao | 473000 | 18.00 | 68059.129111111111 |
| Monaco | 34000 | 1.50 | 58706.394666666667 |
| Hong Kong | 6782000 | 1075.00 | 16339.812666046512 |
| Singapore | 3567000 | 618.00 | 14949.008407766990 |
| Gibraltar | 25000 | 6.00 | 10791.6166666666666667 |
| Holy See (Vatican City State) | 1000 | 0.40 | 6474.9700000000000000 |
| Bermuda | 65000 | 53.00 | 3176.4003773584905660 |
| Malta | 380200 | 316.00 | 3116.1817645569620253 |
| Maldives | 286000 | 298.00 | 2485.6931812080536913 |
| Bangladesh | 129155000 | 143998.00 | 2323.0176817733579633 |

- using CTE (common table expression) and the result of the previous step, determine
the maximum, minimum and median of the ratio mentioned in the previous step:

| min_val | max_val | median_val |
|--------:|---------:|------------:|
| 0.00000000000000000000 | 68059.129111111111 | 174.70900803619625 |

- challenge yourself: using UNION or otherwise write a query such that the result set
for this query has two columns "Metric" and "Value" and contains exactly three lines
with maximum, minimum and median values in the "Value" column, and the metic
names (i.e. literally 'Minimum', 'Maximum' and 'Median') in the "Metric" column:

| Metric | Value |
|--------|------:|
| Minimum | 0 |
| Maximum | 68059.1291111111 |
| Median | 174.70900803619625 |