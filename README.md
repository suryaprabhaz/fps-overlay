# SuryaHUD — FPS & System Overlay

## What the display measures

FPS reflects the overlay render loop. It does not measure frames presented by a separate game. Ping probes start at least 500 ms apart and wait for the previous task to complete. The displayed average comes from the configured host. Accent colors are converted when the setting changes.

## Windows x64 packaging

Close any running copy and run `publish.bat` on Windows with .NET 8 SDK. It runs the solution tests, publishes a self-contained executable and generates a SHA-256 sidecar in Build/Release. Compare with `Get-FileHash Build/Release/SuryaHUD.exe`. Test the resulting binary on a clean Windows machine before distributing. Record CPU time and working set at the same refresh rate with the same ping target.

A Windows desktop overlay focused on lightweight rendering, passive system monitoring and gaming-friendly presentation.

## Why it is interesting

Unlike process-injection overlays, SuryaHUD is designed around standard Windows APIs and a passive monitoring model. The project combines:

- C# / .NET 8
- WPF settings UI
- Win32 integration
- Direct3D / Direct2D rendering
- Real-time metric collection
- Automated unit tests
- Windows CI

## Engineering goals

The important metric is not a marketing claim such as “sub-millisecond” or “<2% CPU”; it is **measured overhead on real hardware**. Releases should record CPU usage, memory usage, update rate and frame-time impact.

See [docs/architecture.md](docs/architecture.md) for the system design and [CONTRIBUTING.md](CONTRIBUTING.md) for development standards.

## Build

Requires the .NET 8 SDK and Windows.

```bash
dotnet restore SuryaHUD.sln
dotnet build SuryaHUD.sln --configuration Release
dotnet test SuryaHUD.sln --configuration Release
```

For a distributable build, use `publish.bat`.

## Author

[@suryaprabhaz](https://github.com/suryaprabhaz)
