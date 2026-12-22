<!-- Generated from the code. To change it, edit the survey and run:
     flutter test --update-goldens test/doc -->

# Alcohol Use Disorders Identification Test (AUDIT)

Ten questions about your use of alcohol.

| Id | `audit` |
| --- | --- |
| Category | Lifestyle and health behaviour |
| Also in | Mental health |
| Time to complete | 3 min |
| Suggested expiry | 7 days |
| Asks about | the last 365 days |

> [!WARNING]
> What a standard drink is differs between countries. Override the introduction to explain it with local examples. The manual also recommends changing the "six or more drinks" of question 3 where a standard drink is not 10 grams of alcohol.

## Scores

| Scale | Items | Bands from |
| --- | --- | --- |
| `total` | See `AuditScorer` | - |
| `audit_c` | See `AuditScorer` | - |

## Languages

| Language | Status | Source |
| --- | --- | --- |
| en | original | - |

## Differences from the published form

- Participants who never drink skip to question 9, as the manual suggests for computerised versions. The skipped questions count as zero.
- The second skip in the manual, when questions 2 and 3 are both zero, is not used.

## Licence

- Terms: Free to reproduce and translate for non-commercial purposes (<https://www.who.int/publications/i/item/WHO-MSD-MSB-01.6a>)
- Commercial use: **No**
- Credit: World Health Organization, Department of Mental Health and Substance Dependence

## References

- Babor TF, Higgins-Biddle JC, Saunders JB, Monteiro MG. AUDIT: The Alcohol Use Disorders Identification Test: Guidelines for use in primary care. 2nd ed. Geneva: World Health Organization; 2001. <https://www.who.int/publications/i/item/WHO-MSD-MSB-01.6a>
- Saunders JB, Aasland OG, Babor TF, de la Fuente JR, Grant M. Development of the Alcohol Use Disorders Identification Test (AUDIT): WHO Collaborative Project on Early Detection of Persons with Harmful Alcohol Consumption-II. Addiction. 1993;88(6):791-804. <https://doi.org/10.1111/j.1360-0443.1993.tb02093.x>
- Bush K, Kivlahan DR, McDonell MB, Fihn SD, Bradley KA. The AUDIT Alcohol Consumption Questions (AUDIT-C): An effective brief screening test for problem drinking. Archives of Internal Medicine. 1998;158(16):1789-1795. <https://doi.org/10.1001/archinte.158.16.1789>
