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
- 2026-12-22: renamed the project and GitHub repository to **RavenVitals**. README title, badges and links, user-facing app titles and messages, the update source and the Simplified Chinese language pack now use the new name. The application icon and existing screenshots are still upstream v5.0.4 assets.
- 2026-12-22: migrated all application-owned identifiers to RavenVitals. The project files are now `RavenVitals.csproj` and `RavenVitals.cs`; the executable and release asset are `RavenVitals.exe` and `RavenVitals.zip`; settings live in `HKCU\Software\RavenVitals`; local, roaming and document data use `RavenVitals`; the scheduled task, shortcut, backup file, single-instance/ETW names and user agent now use the new name. Existing `KinetikStats` and older `Kinetik` settings, profiles, history, startup entries and shortcuts are migrated on first start. The old name remains in the migration code, developer helpers, upstream attribution and historical version notes. The embedded shared `KinetikSuite` support library, shared Kinetik-suite theme/companion integration keys and the `.kinetik` settings-file extension remain for compatibility.
- 2026-12-22: released **RavenVitals 1.0.0**, the first independent release. The app version numbering starts at 1.0.0; the imported source remains Kinetik Stats v5.0.4.
- 2026-12-22: re-cut the v1.0.0 release with the new identifiers. Its asset is `RavenVitals.zip` containing `RavenVitals.exe`; the earlier `KinetikStats`-named 1.0.0 build must be updated manually.
- The remaining imported C# source files are unmodified from upstream v5.0.4.

This repository is not affiliated with or endorsed by the original author.
