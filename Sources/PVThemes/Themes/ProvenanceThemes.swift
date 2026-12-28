//
//  ProvenanceThemes.swift
//  PVThemes
//
//  Created by Joseph Mattiello on 10/23/24.
//

#if canImport(UIKit)
import UIKit
#else
import AppKit
#endif

public enum ProvenanceThemes: String, CaseIterable, PaletteProvider {
    case `default`
    case auto
    case dark
    case light
    case retrowave

    public var palette: any UXThemePalette {
        let palette: any UXThemePalette
        switch self {
        case .auto:
            #if canImport(UIKit)
            let isDark = UITraitCollection.current.userInterfaceStyle == .dark
            #else
            // NSApplication is main-actor isolated. Background color providers use their drawing context.
            let isDark: Bool
            if Thread.isMainThread {
                isDark = MainActor.assumeIsolated {
                    ThemeManager.palette(for: NSApplication.shared.effectiveAppearance).dark
                }
            } else {
                isDark = ThemeManager.palette(for: NSAppearance.currentDrawing()).dark
            }
            #endif
            palette = isDark ? DarkThemePalette() : LightThemePalette()
        case .default:
            palette = RetroWaveThemePalette() // UITraitCollection.current.userInterfaceStyle == .dark ? DarkThemePalette() : LightThemePalette()
        case .dark:
            palette = DarkThemePalette()
        case .light:
            palette = LightThemePalette()
        case .retrowave:
            palette = RetroWaveThemePalette()
        }
        return palette
    }
}
