//
//  PVThemesTests.swift
//  PVSupportTests
//
//  Created by Joseph Mattiello on 11/22/18.
//  Copyright © 2018 Provenance Emu. All rights reserved.
//

@testable import PVThemes
#if canImport(UIKit)
import UIKit
#else
import AppKit
#endif
import SwiftUI
import XCTest

class PVThemesTests: XCTestCase {
    func testPaletteRGBValues() {
        XCTAssertEqual(UIColor.iOS.blue, UIColor(red: 0, green: 122.0 / 255, blue: 1, alpha: 1))
        XCTAssertEqual(UIColor.grey.g333, UIColor(red: 0.2, green: 0.2, blue: 0.2, alpha: 1))
        XCTAssertEqual(UIColor.CGA.blue, UIColor(red: 0, green: 0, blue: 170.0 / 255, alpha: 1))
        XCTAssertEqual(UIColor.ConsoleColors.psxCyan, UIColor(red: 0, green: 171.0 / 255, blue: 159.0 / 255, alpha: 1))
        XCTAssertEqual(Color.grey.gEEE, Color(red: 238.0 / 255, green: 238.0 / 255, blue: 238.0 / 255))
        XCTAssertEqual(Color.iOS.blue, Color(red: 0, green: 122.0 / 255, blue: 1))
    }

    #if os(macOS)
    func testAutomaticPaletteUsesEffectiveAppearance() throws {
        let light = try XCTUnwrap(NSAppearance(named: .aqua))
        let dark = try XCTUnwrap(NSAppearance(named: .darkAqua))
        XCTAssertFalse(ThemeManager.palette(for: light).dark)
        XCTAssertTrue(ThemeManager.palette(for: dark).dark)
    }

    func testGrayscaleColorEncoding() throws {
        let white = try XCTUnwrap(CodableColor(uiColor: .white))
        XCTAssertEqual(white.red, 1, accuracy: 0.001)
        XCTAssertEqual(white.green, 1, accuracy: 0.001)
        XCTAssertEqual(white.blue, 1, accuracy: 0.001)
        XCTAssertEqual(white.alpha, 1, accuracy: 0.001)
    }

    func testAppKitPaletteAndColorAdjustments() {
        XCTAssertFalse(ProvenanceThemes.light.palette.dark)
        XCTAssertTrue(ProvenanceThemes.dark.palette.dark)
        XCTAssertEqual(ProvenanceThemes.light.palette.menuText, .controlAccentColor)
        XCTAssertEqual(NSColor.white.subtractAlpha(0.25).alphaComponent, 0.75, accuracy: 0.001)
    }
    #endif

    #if canImport(UIKit)
    func testNamespaceColorLists() {
        let cga = UIColor.CGA.allCases
        let console = UIColor.ConsoleColors.allCases
        XCTAssertEqual(cga.count, 14)
        XCTAssertEqual(cga.first, UIColor.CGA.blue)
        XCTAssertEqual(console.count, 16)
        XCTAssertEqual(console.first, UIColor.ConsoleColors.xboxLightGreen)
        XCTAssertTrue(cga.contains(UIColor.CGA.random()))
        XCTAssertTrue(console.contains(UIColor.ConsoleColors.random()))
    }

    #endif
    func testPremiumPaletteTextContrast() {
        let palettes = CGAThemes.allCases.map(\.palette) + [ProvenanceThemes.retrowave.palette]
        for palette in palettes {
            let pairs: [(UIColor, UIColor)] = [
                (palette.gameLibraryText, palette.gameLibraryBackground),
                (palette.gameLibraryCellText, palette.gameLibraryCellBackground ?? palette.gameLibraryBackground),
                (palette.gameLibraryHeaderText, palette.gameLibraryHeaderBackground),
                (palette.settingsCellText ?? palette.gameLibraryText, palette.settingsCellBackground ?? palette.gameLibraryBackground),
                (palette.menuText, palette.menuBackground),
                (palette.defaultTintColor, palette.gameLibraryBackground)
            ]
            for (text, background) in pairs {
                XCTAssertGreaterThanOrEqual(contrast(text, background), 4.5, "\(palette.name) has insufficient text contrast")
            }
        }
    }

    func testPaletteRolesSurviveProtocolDispatch() {
        for theme in CGAThemes.allCases {
            let palette = theme.palette
            XCTAssertNotNil(palette.gameLibraryCellBackground, palette.name)
            XCTAssertNotNil(palette.settingsCellTextDetail, palette.name)
            XCTAssertNotEqual(palette.gameLibraryBackground, palette.gameLibraryCellBackground, palette.name)
            XCTAssertEqual(palette.gameLibraryCellText, palette.settingsCellText, palette.name)
            #if canImport(UIKit)
            XCTAssertEqual(palette.dark, palette.keyboardAppearance == .dark, palette.name)
            #endif
        }
    }

    private func contrast(_ first: UIColor, _ second: UIColor) -> CGFloat {
        let values = [luminance(first), luminance(second)].sorted()
        return (values[1] + 0.05) / (values[0] + 0.05)
    }

    private func luminance(_ color: UIColor) -> CGFloat {
        var red: CGFloat = 0
        var green: CGFloat = 0
        var blue: CGFloat = 0
        #if os(macOS)
        guard let color = color.usingColorSpace(.sRGB) else {
            XCTFail("Cannot measure contrast outside RGB")
            return 0
        }
        #endif
        color.getRed(&red, green: &green, blue: &blue, alpha: nil)
        func linear(_ component: CGFloat) -> CGFloat {
            component <= 0.04045 ? component / 12.92 : pow((component + 0.055) / 1.055, 2.4)
        }
        return 0.2126 * linear(red) + 0.7152 * linear(green) + 0.0722 * linear(blue)
    }
}
