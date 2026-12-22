# MakeWin32.ahk

This script generates a "projection" of the Win32 API for AutoHotkey v2.1 based on metadata provided by the [win32metadata](https://github.com/microsoft/win32metadata/) project.

This is an early preview version.

`MakeWin32.ahk` parses `Win32metadata.winmd` and generates script files, writing them to the `test\Win32` directory. It also copies some necessary source files from the `input` directory.

Requirements:
  - AutoHotkey v2.1-alpha... (check `#Requires` at the top of the script).
  - `Windows.Win32.winmd`
  - `Microsoft.Direct3D.D3D12.winmd` (for win32metadata v71.0.45-preview and later)

The two winmd files can be extracted from the NuGet package, which has a filename like `Microsoft.Windows.SDK.Win32Metadata.*.nupkg`, but is essentially a ZIP file and can be opened by File Explorer in Windows 11. The package file can be downloaded from [win32metadata/releases](https://github.com/microsoft/win32metadata/releases) or [NuGet](https://www.nuget.org/packages/Microsoft.Windows.SDK.Win32Metadata/).

**Note:** This script and the metadata files are required only to build the projection, not to use it.

Refer to [Releases](https://github.com/AutoHotkey/win32.ahk/releases), the `output` git branch or `lib/*` tags for usable libraries and usage documentation.
