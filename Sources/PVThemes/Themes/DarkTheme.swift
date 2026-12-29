//
//  DarkTheme.swift
//  Provenance
//
//  Created by Joseph Mattiello on 7/20/24.
//  Copyright © 2024 Provenance Emu. All rights reserved.
//

import Foundation
#if canImport(UIKit)
import UIKit
#else
import AppKit
#endif

public
struct DarkThemePalette: UXThemePalette {

    enum Colors {
        static let lightBlue: UIColor   = UIColor(rgb: 0x18A9F7)
        static let blueishGrey: UIColor = UIColor(rgb: 0x848489)
    }

    public var name: String { "Provenance Dark" }
    public var group: String { "Provenance" }

#if !os(tvOS)
    public var statusBarColor: UIColor? { .grey.g1C }
#endif
    public var defaultTintColor: UIColor { .Provenance.blue }
    
#if canImport(UIKit)
    public var keyboardAppearance: UIKeyboardAppearance = .dark
#endif
    
    public var switchON: UIColor? { Colors.lightBlue }
    public var switchThumb: UIColor? { .grey.gEEE }

    public var gameLibraryBackground: UIColor { .black }
    public var gameLibraryText: UIColor { .grey.gEEE }

    public var gameLibraryHeaderBackground: UIColor { UIColor.black }
    public var gameLibraryHeaderText: UIColor { .Provenance.blue }

    public var barButtonItemTint: UIColor? { Colors.lightBlue }
    public var navigationBarBackgroundColor: UIColor? { .grey.g1C }
    public var navigationBarTitleColor: UIColor? { .grey.gEEE }
    public var gameLibraryCellBackground: UIColor? { .grey.g1C }
    public var menuText: UIColor { .grey.gEEE }

    public var settingsHeaderBackground: UIColor? { .black }
    public var settingsHeaderText: UIColor? { .grey.middleGrey }

    public var settingsCellBackground: UIColor? { .grey.g29 }
    public var settingsCellText: UIColor? { .grey.gEEE }
}
