<!-- Generated from the code. To change it, edit the survey and run:
     flutter test --update-goldens test/doc -->

# International Physical Activity Questionnaire, short form (IPAQ-SF)

Questions about the time you spent being physically active in the last 7 days.

| Id | `ipaq_sf` |
| --- | --- |
| Category | Lifestyle and health behaviour |
| Also in | Physical health and symptoms |
| Time to complete | 4 min |
| Suggested expiry | 3 days |
| Asks about | the last 7 days |

## Scores

| Scale | Items | Bands from |
| --- | --- | --- |
| `total` | See `IpaqSfScorer` | - |
| `vigorous` | See `IpaqSfScorer` | - |
| `moderate` | See `IpaqSfScorer` | - |
| `walking` | See `IpaqSfScorer` | - |
| `sitting_minutes` | See `IpaqSfScorer` | - |

## Languages

| Language | Status | Source |
| --- | --- | --- |
| en | original | The British self-administered form of August 2002. |

## Differences from the published form

- The number of days is chosen from a list. Zero days skips the question on time, like "No vigorous physical activities" does on paper.
- The definition of each activity is on a page of its own, before the question.
- Skipping a question on time replaces "Don't know/Not sure".
- At most 16 hours a day can be entered, the most the scoring rules accept.

## Licence

- Terms: Open access, no permission required (<https://sites.google.com/view/ipaq>)
- Commercial use: Ask first
- Credit: IPAQ Research Committee

## References

- Craig CL, Marshall AL, Sjöström M, Bauman AE, Booth ML, Ainsworth BE, et al. International Physical Activity Questionnaire: 12-country reliability and validity. Medicine and Science in Sports and Exercise. 2003;35(8):1381-1395. <https://doi.org/10.1249/01.MSS.0000078924.61453.FB>
- IPAQ Research Committee. Guidelines for Data Processing and Analysis of the International Physical Activity Questionnaire (IPAQ) - Short and Long Forms. 2005. <https://sites.google.com/view/ipaq/score>
