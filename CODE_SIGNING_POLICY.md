# Code signing policy

Free code signing provided by [SignPath.io](https://about.signpath.io/), certificate by [SignPath Foundation](https://signpath.org/).

> Status: application to SignPath Foundation pending. Until it is accepted, releases are **unsigned**.

## What is signed
Only binaries built by this repository's GitHub Actions workflow (`.github/workflows/contad-desk.yml` → `flutter-build.yml`) from the source code in this repository:
- the executables and libraries compiled in CI (`rustdesk.exe`, `librustdesk.dll`, the Flutter plugin libraries, `dylib_virtual_display.dll`, `printer_driver_adapter.dll`, `WindowInjection.dll`);
- the self-extracting executable distributed to users (`contad-desk-*-x86_64.exe`).

The prebuilt upstream components are included as they are and are **not** re-signed by this project:
- `flutter_windows.dll`, the Flutter engine;
- `RustDeskPrinterDriverRenderFilter.dll` and `usbmmIdd.dll`, already signed by Microsoft.

The exact rules are in [`.signpath/artifact-configurations/`](.signpath/artifact-configurations/).

Every signing request is started by the CI workflow and **must be manually approved** by an approver below. Nothing built outside CI is ever signed.

## Upstream
This project is a visible GitHub fork of [rustdesk/rustdesk](https://github.com/rustdesk/rustdesk), which publishes signed builds. Release branches are based on upstream release tags (currently `1.5.3`). Every change in this fork, including changes merged from upstream, is reviewed by a team member before release.

## Team roles
All team members use multi-factor authentication on GitHub and SignPath.

| Role | Members |
|---|---|
| Committers and reviewers | [fiscalsetor03-dot](https://github.com/fiscalsetor03-dot) |
| Approvers | [fiscalsetor03-dot](https://github.com/fiscalsetor03-dot) |

## Privacy
See [PRIVACY.md](PRIVACY.md). The program only connects to CONTAD's own server, `desk.contadsrv.tech`, and to the remote computer that a session is established with.
