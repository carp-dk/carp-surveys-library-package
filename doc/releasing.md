# Releasing

Merging a pull request with a new version releases it. Nobody needs a pub.dev password or token,
as pub.dev trusts the workflows of this repository.

## A new version

1. Change `version` in `pubspec.yaml`, following [semantic versioning](https://semver.org).
2. In `CHANGELOG.md`, add `## [<version>] - <date>` below `## [Unreleased]`, so that the changes
   are in the new version. The date is like `2026-12-31`.
3. Update the links at the end of `CHANGELOG.md`:

   ```text
   [Unreleased]: https://github.com/carp-dk/carp-surveys-library-package/compare/v0.2.0...HEAD
   [0.2.0]: https://github.com/carp-dk/carp-surveys-library-package/compare/v0.1.0...v0.2.0
   ```

4. Merge the pull request into `main`.

The rest is automatic:

| Workflow | What it does |
| --- | --- |
| [CI](../.github/workflows/ci.yml) | Checks the commit on `main` |
| [Release](../.github/workflows/release.yml) | Creates the tag `v<version>`, if there is none yet |
| [Publish](../.github/workflows/publish.yml) | Publishes to pub.dev, then creates the GitHub release |

Commits which are pushed to `main` without a pull request are not released.

## The changelog

[`CHANGELOG.md`](../CHANGELOG.md) has the format of [Keep a
Changelog](https://keepachangelog.com/en/1.1.0/). The section of a version is also the text of its
GitHub release. Every pull request adds its changes under `## [Unreleased]`, below one of these:

| Heading | For |
| --- | --- |
| `### Added` | New surveys, languages and features |
| `### Changed` | Changes to what was already there |
| `### Deprecated` | What will be removed soon |
| `### Removed` | What is gone |
| `### Fixed` | Mistakes which were corrected, also in texts and scores |
| `### Security` | Vulnerabilities |

It is for people who run studies and build apps, not a list of commits:

- Say what it means for them: "GAD-7 is available in German", not "Add de.json".
- Start with **Breaking:** if they have to do something, and say what.
- Say which survey and language is affected if a text or score changes. Studies need to know this to
  compare their data.
- Leave out what they do not notice, such as changes to tests.
- Write every entry on one line, as GitHub shows line breaks in the text of a release.

A test checks the format, and that the version in `pubspec.yaml` has a section.

## If it fails

Open **Actions**, then **Publish**, then **Run workflow**, and choose the tag. A version which is
already on pub.dev is not published again, but still gets its GitHub release.

A published version cannot be changed or deleted. If it has a mistake, release a new one. Within
seven days you can also retract it, under **Admin** on pub.dev.

## One-time setup

pub.dev only accepts automated publishing for packages which already exist, so the first version
is published by hand.

### 1. GitHub

Under **Settings**, then **Environments**, create an environment with the name `pub.dev`:

- **Required reviewers:** the people who approve a release. Without them, every merged pull request
  with a new version is published right away.
- **Deployment branches and tags:** choose *Selected branches and tags*, and add the tag rule `v*`.

### 2. The first version

Merge the first version into `main`. Release creates the tag, and Publish stops with a message that
the first version has to be published by hand. Publish exactly what was tagged:

```bash
git fetch --tags && git checkout v0.1.0
```

```bash
flutter pub publish
```

It opens a browser to sign in with a Google account, which becomes the uploader of the package.

### 3. pub.dev

Sign in with the same account and open the **Admin** tab of the
[package](https://pub.dev/packages/carp_surveys_library_package/admin).

1. Under **Transfer to publisher**, choose `carp.dk`, as for the other CARP packages. You have to be
   a member of the publisher, and **it cannot be undone**.
2. Under **Automated publishing**, set these and choose **Update**:

   | Setting | Value |
   | --- | --- |
   | Enable publishing from GitHub Actions | On |
   | Repository | `carp-dk/carp-surveys-library-package` |
   | Tag pattern | `v{{version}}` |
   | Enable publishing from `push` events | Off |
   | Enable publishing from `workflow_dispatch` events | **On** |
   | Require GitHub Actions environment | On |
   | Environment | `pub.dev` |

`workflow_dispatch` is how Release starts Publish. GitHub does not start workflows for tags which
were created by another workflow, so `push` is not used.

### 4. The first GitHub release

Run Publish again on the tag, as described [above](#if-it-fails). It sees that the version is on
pub.dev, and creates the GitHub release.
