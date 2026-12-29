//
//  File.swift
//  PVThemes
//
//  Created by Joseph Mattiello on 10/28/24.
//

import Foundation
#if canImport(UIKit)
import UIKit.UIColor
#elseif canImport(AppKit)
import AppKit
#endif

public extension UIColor {
    enum ConsoleColors {
        public static let xboxLightGreen: UIColor       = UIColor(rgb: 0x77bb44)
        public static let xboxMediumGreen: UIColor      = UIColor(rgb: 0x2ca243)
        public static let xboxDarkGreen: UIColor        = UIColor(rgb: 0x107c10)
        
        public static let psxRed: UIColor               = UIColor(rgb: 0xdf0024)
        public static let psxYellow: UIColor            = UIColor(rgb: 0xf3c300)
        public static let psxCyan: UIColor              = UIColor(rgb: 0x00ab9f)
        public static let psxBlue: UIColor              = UIColor(rgb: 0x2e6db4)
        
        public static let famicomWhite: UIColor         = UIColor(rgb: 0xfcfcfc)
        public static let famicomGold: UIColor          = UIColor(rgb: 0x846d21)
        public static let famicomRed: UIColor           = UIColor(rgb: 0x940a24)
        public static let famicomGrey: UIColor          = UIColor(rgb: 0x777777)
        
        public static let gameboyGold: UIColor          = UIColor(rgb: 0x9ca04c)
        public static let gameboyGrey: UIColor          = UIColor(rgb: 0x717286)
        public static let gameboyLightGrey: UIColor     = UIColor(rgb: 0xdad6d7)
        public static let gameboyBlack: UIColor         = UIColor(rgb: 0x010105)
        public static let gameboyRed: UIColor           = UIColor(rgb: 0xad1035)

#if canImport(UIKit)
        static public var allCases: [UIColor] {
            [.ConsoleColors.xboxLightGreen, .ConsoleColors.xboxMediumGreen, .ConsoleColors.xboxDarkGreen,
             .ConsoleColors.psxRed, .ConsoleColors.psxYellow, .ConsoleColors.psxCyan, .ConsoleColors.psxBlue,
             .ConsoleColors.famicomWhite, .ConsoleColors.famicomGold, .ConsoleColors.famicomRed, .ConsoleColors.famicomGrey,
             .ConsoleColors.gameboyGold, .ConsoleColors.gameboyGrey, .ConsoleColors.gameboyLightGrey, .ConsoleColors.gameboyBlack, .ConsoleColors.gameboyRed]
        }

        static public func random() -> UIColor {
            allCases.randomElement()!
        }
#endif
    }
}

#if !canImport(UIKit)
// AppKit has no custom allCases array. Preserve its original synthesized conformance.
extension UIColor.ConsoleColors: CaseIterable {}
#endif
