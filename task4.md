- Determine the average life epectancy for each language in a simple (and not really a
correct) way: for each language just average out the life expectancy of all countries
where this language is spoken: query returned 453 rows, top 10 by average_life_expectancy:

| Language | average_life_expectancy |
|----------|------------------------:|
| Catalan | 81.1500000000000000 |
| Ainu | 80.7000000000000000 |
| Canton Chinese | 80.3000000000000000 |
| Romansh | 79.6000000000000000 |
| Fukien | 79.5000000000000000 |
| Chiu chau | 79.5000000000000000 |
| Eskimo Languages | 79.4000000000000000 |
| Icelandic | 79.4000000000000000 |
| Sardinian | 79.0000000000000000 |
| Mandarin Chinese | 79.0000000000000000 |

- What would be a more correct way to compute average life expectancies per
language? Challenge yourself by coming up with the solution that is as accurate as
possible given the data available in the database:

I used a weighted average based on the estimated number of speakers for each language in each country.
* **1:** Calculated the absolute number of speakers per country:  
  $Speakers_{country} = Population_{country} \times (\frac{Percentage_{language}}{100})$
* **2:** Calculated the weighted average:  
  $WeightedAvg = \frac{\sum (LifeExpectancy_{country} \times Speakers_{country})}{\sum Speakers_{country}}$

top 10 by average_life_expectancy:

  | Language | weighted_average_life_expectancy |
|----------|---------------------------------:|
| Japanese | 80.588607800639972959475 |
| Canton Chinese | 79.637681306790853960643 |
| Romansh | 79.600000000000000000000 |
| Swedish | 79.513975808243457841661 |
| Fukien | 79.500000000000000000000 |
| Chiu chau | 79.500000000000000000000 |
| Eskimo Languages | 79.400000000000000000000 |
| Icelandic | 79.400000000000000000000 |
| Philippene Languages | 79.342409489997661514913 |
| Sardinian | 79.000000000000000000000 |

This reflects the life expectancy of the *average speaker* of the language, rather than the average of the countries. For example, if Spanish is spoken in a high-population country with low life expectancy and a tiny country with high life expectancy, the weighted average will correctly lean toward the larger population's reality.

The results between the two queries differ significantly, especially for global languages like English, Spanish, and Chinese, where the simple average is often skewed by small island nations with high life expectancy.