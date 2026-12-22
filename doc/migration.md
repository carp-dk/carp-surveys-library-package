# Moving to the library

Many CARP studies have their own copy of the same `Survey` class and surveys. To replace such
a copy:

1. Delete the copied survey class.
2. Use the survey from `CarpSurveys`. The names are nearly the same:

   | Copied class | Library |
   | --- | --- |
   | `surveys.who5.survey` | `CarpSurveys.who5.createTask()` |
   | `title`, `description` | The same, as translation keys |
   | `minutesToComplete`, `expire` | The same |

3. Load the texts, and add them to the files you upload, as described in [translations in apps
   and studies](study-translations.md).
4. Delete the old texts from the translation files of the study. Some have the same key as in
   the library, such as `survey.who5.title`, and would be shown instead.

> [!CAUTION]
> Do not switch while a study is collecting data. Task and step ids are different, so the
> results would no longer match.

If your app has a class called `Survey` too, import the library with a prefix, or hide yours.

## Combining with older data

Step ids are different, such as `who5_1` instead of `survey.who5.question.1`. The answer
values are the same as in most earlier studies, with these exceptions:

| Survey | Difference |
| --- | --- |
| BFI-10 | Answers are 1 to 5, as published. Some studies used 0 to 4, so add 1 |
| Demographics, smoking | Value 3 is "less than once a day". One study used it for "1-5 cigarettes per day" |
| Demographics, smoking | Values 4 to 6 can have other ranges in that study too, so compare the texts |
| Daily symptoms, cardiovascular event | Values are the same, but the ids were shared by two surveys. Use the step ids to tell them apart |

Also check the wording. At least one study used its own Danish translation of WHO-5 instead of
the official one, which can affect the scores.

## Surveys which are not in the library

KSS, ESS, EQ-5D-5L, FAS, I-PANAS-SF and PADLS are used in earlier studies, but not included.
[Licensing](licensing.md) explains why. Keep them in the study, using
[the same system](using-surveys.md#your-own-surveys).

Informed consent, onboarding and cognitive tests are not surveys. For cognitive tests, use
[`cognition_package`](https://pub.dev/packages/cognition_package).
