# RavenVitals installers

`RavenVitals-Setup.exe` and `RavenVitals.msi` install the same application for the current Windows user in `%LOCALAPPDATA%\Programs\RavenVitals`. Installation needs no administrator rights. Both installs add a Start menu shortcut, a desktop shortcut and an entry in **Windows Settings → Apps**.

The EXE is a WiX Burn bundle that carries the MSI. Installing through the bundle hides the MSI's own Add/Remove entry, so only the bundle's per-user entry is visible. Choose either the EXE or the MSI, not both. Uninstalling removes the installed files and shortcuts; the user's RavenVitals settings and data are left in place.

The installers do not include the .NET 10 Desktop Runtime. It remains a prerequisite for running RavenVitals.

## Building

The installer build needs the [.NET 10 SDK](https://dotnet.microsoft.com/download/dotnet/10.0) and [WiX 6.0.2](https://wixtoolset.org/) (WiX 7 adds an OSMF EULA and is not used here). Build the application first, then run:

```powershell
dotnet tool install --global wix --version 6.0.2
.\installer\build-installers.ps1 -ExePath .\RavenVitals.exe -OutDir .\installer\out
```

The script adds the WiX UI and BootstrapperApplications 6.0.2 extensions when needed, validates the executable version, and writes `RavenVitals.msi` and `RavenVitals-Setup.exe`. Pass `-Wix` if `wix` is not on `PATH`, and `-Version` when the application version changes.

The root `README.md`, `PROVENANCE.md`, `RELEASE_NOTES.md` and `LICENSE` are included in the installation folder. The license pages use `GPL-3.0.rtf`, which is generated from `LICENSE`.
