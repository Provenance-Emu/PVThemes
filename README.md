# PVThemes

Provenance theme palettes, appearance and settings integration from Provenance 8a7617a893. The original PVThemes, PVThemes-Static and PVThemes-Dynamic products remain available. Keep the PVCoreSDK revision aligned with the consuming app. Palette constants use the built-in RGB initializers with six-digit RRGGBB values.

## Precompiled Apple builds

Source remains the default. For iOS, tvOS, their simulators and Mac Catalyst,
set `PV_THEMES_BINARY=1` during package resolution and the build to use the static
PVThemes XCFramework from release 1.0.1. Keep the SwiftPM product dependency
so its resource bundle and SDK dependencies are included. Unset the variable
and resolve from a clean build directory to return to source.

Use the release tag's commit SHA with SwiftPM's `revision:` requirement.
SwiftPM rejects `exact:` and `from:` while PVCoreSDK is pinned by revision.
