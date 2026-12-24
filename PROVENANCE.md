# Provenance

This repository is **RavenVitals**, an independent project based on **Kinetik Stats v5.0.4**.

- Repository: <https://github.com/Yuraven/RavenVitals>
- Upstream project: <https://github.com/WastedDesigner/Kinetik>
- Imported source: v5.0.4, upstream commit `5288fd098bbf07a9c391c49f8e595404d988c86f` (2026-11-25)
- Import date: 2026-12-22
- Fork maintainer: Yuraven
- License: GNU General Public License v3.0 or later (see `LICENSE`)
- Original copyright: © 2026 Akila Sella Hennedige
- Fork modifications: © 2026 Yuraven, licensed under GPL-3.0-or-later

This repository starts with a fresh initial commit and intentionally contains no upstream Git history. Only the v5.0.4 source tree and its own documentation and screenshots are included; material from Kinetik Stats v6.0.0 and later is not part of this repository.

## Changes

- 2026-12-22: added English / Simplified Chinese language switching (settings, menus, stat labels and settings-page text) in the fork's source and `lang/zh-CN.json`. The in-app update check points at this repository instead of upstream, so it cannot pull v6 builds.
- 2026-12-22: renamed the project and GitHub repository to **RavenVitals**. README title, badges and links, user-facing app titles and messages, the update source and the Simplified Chinese language pack now use the new name. At that point, the application icon and existing screenshots were still upstream v5.0.4 assets.
- 2026-12-23: completed the fork's identifier cleanup. The project files are `RavenVitals.csproj` and `RavenVitals.cs`; the executable and release asset are `RavenVitals.exe` and `RavenVitals.zip`; settings live in `HKCU\Software\RavenVitals`; local, roaming and document data use `RavenVitals`; the scheduled task, shortcut, backup file, single-instance/ETW names, user agent and companion interface use RavenVitals names. The embedded shared support namespace is `RavenVitalsSuite`, theme settings live under `Software\RavenVitals\Theme`, and settings/profile files use the `.rv` extension. The KinetikStats/Kinetik migration code, `.kinetik` file support, shared suite theme/companion/focus integration and other Kinetik app names were removed. Existing KinetikStats settings, files, tasks and shortcuts are not imported.
- 2026-12-22: released **RavenVitals 1.0.0**, the first independent release. The app version numbering starts at 1.0.0; the imported source remains Kinetik Stats v5.0.4.
- 2026-12-22: re-cut the v1.0.0 release with the new identifiers. Its asset is `RavenVitals.zip` containing `RavenVitals.exe`; the earlier `KinetikStats`-named 1.0.0 build must be updated manually.
- 2026-12-23: retargeted the project from .NET 8 to .NET 10 LTS (`net10.0-windows10.0.19041.0`), updated `global.json` and the build instructions, and released 1.0.1. .NET 8 reached end of support on 2026-11-10; the runtime requirement is now the .NET 10 Desktop Runtime.
- 2026-12-23: added `README.zh-CN.md`, a complete Simplified Chinese translation of `README.md`, with a language switch at the top of both files.
- 2026-12-23: refreshed the README screenshots and the social preview with captures of RavenVitals 1.0.1 (English UI, Graphite app theme): all ten settings pages, the Mono desktop widget and the Yellow terminal web dashboard. The README icon now uses the current application icon; the old Kinetik wording is no longer present in the README images. These are documentation-only changes; the application and release assets are unchanged.
- 2026-12-23: added per-user EXE and MSI installers for **RavenVitals 1.0.2**. Both install to `%LOCALAPPDATA%\Programs\RavenVitals` without administrator rights and can be removed from Windows Settings → Apps; the EXE is a Burn bundle that wraps the MSI. The portable zip is still published. The application itself has no feature changes in 1.0.2 apart from the version number.
- 2026-12-24: released **RavenVitals 1.0.3**, fixing clipped settings descriptions. Long descriptions, notably in Simplified Chinese, now wrap onto as many lines as they need and grow the row instead of ending in an ellipsis; the application and installers are otherwise unchanged from 1.0.2 apart from the version number.
- The imported source remains licensed GPL-3.0-or-later; original copyright and upstream attribution are retained.

This repository is not affiliated with or endorsed by the original author.
