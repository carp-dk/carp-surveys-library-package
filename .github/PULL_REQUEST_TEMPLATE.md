## What and why

<!-- What changes, and why. Link the issue if there is one. -->

## Checklist

- [ ] `dart format .`, `flutter analyze` and `flutter test` pass
- [ ] `CHANGELOG.md` describes the change for users, under `Unreleased`
- [ ] No participant data or licensed questionnaires are included

**For a new survey** (see [adding a survey](https://docs.carp.dk/docs/flutter-plugins/surveys-library/contributing/adding-a-survey))

- [ ] The terms of use allow sharing it in an open source app, with a link
- [ ] The wording and the answer values match the published form
- [ ] Images and video are listed in the metadata, and their terms allow sharing them
- [ ] The scoring is tested with an example worked out by hand
- [ ] A second person compared it with the published form
- [ ] A pull request for the documentation adds it to the surveys and the references

**For a translation** (see [adding a translation](https://docs.carp.dk/docs/flutter-plugins/surveys-library/contributing/adding-a-translation))

- [ ] The status and the source are right
- [ ] A fluent speaker read it, unless its status is `draft`

**For a change to a released survey**

- [ ] The ids of the survey and its steps, and the answer values, are the same
