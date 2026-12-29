//
//  CommmonColors.swift
//  Provenance
//
//  Created by Joseph Mattiello on 7/20/24.
//  Copyright © 2024 Provenance Emu. All rights reserved.
//

import Foundation
#if canImport(UIKit)
import UIKit.UIColor
#endif

public extension UIColor {
    enum Provenance {
        public static let blue: UIColor = UIColor(red: 0.1, green: 0.5, blue: 0.95, alpha: 1.0)
    }

    struct iOS {
        public static let blue: UIColor = UIColor(rgb: 0x007aff)
    }

    struct grey {
        public static let g333: UIColor = UIColor(rgb: 0x333333)
        public static let g1C: UIColor = UIColor(rgb: 0x1C1C1C)
        public static let g6F: UIColor = UIColor(rgb: 0x6F6F6F)
        public static let g29: UIColor = UIColor(rgb: 0x292929)
        public static let gEEE: UIColor = UIColor(rgb: 0xeeeeee)
        public static let middleGrey: UIColor = .init(white: 0.8, alpha: 1.0)
    }
}

#if canImport(SwiftUI)
import SwiftUI
public extension Color {
    enum Provenance {
        public static let blue: Color = Color(red: 0.1, green: 0.5, blue: 0.95)
    }

    enum iOS {
        public static let blue: Color = Color(rgb: 0x007aff)
    }

    enum grey {
        public static let g333: Color = Color(rgb: 0x333333)
        public static let g1C: Color = Color(rgb: 0x1C1C1C)
        public static let g6F: Color = Color(rgb: 0x6F6F6F)
        public static let g29: Color = Color(rgb: 0x292929)
        public static let gEEE: Color = Color(rgb: 0xeeeeee)
        public static let middleGrey: Color = .init(white: 0.8)
    }
}
#endif

public extension UIColor {
    @available(*, deprecated, renamed: "UIColor.Provenance.blue")
    static let provenanceBlue: UIColor = UIColor(red: 0.1, green: 0.5, blue: 0.95, alpha: 1.0)

    @available(*, deprecated, renamed: "UIColor.iOS.blue")
    static let iosBlue: UIColor   = UIColor(rgb: 0x007aff)

    @available(*, deprecated, renamed: "UIColor.grey.g333")
    static let grey333: UIColor = UIColor(rgb: 0x333333)

    @available(*, deprecated, renamed: "UIColor.grey.g1C")
    static let grey1C: UIColor = UIColor(rgb: 0x1C1C1C)

    @available(*, deprecated, renamed: "UIColor.grey.g6F")
    static let grey6F: UIColor = UIColor(rgb: 0x6F6F6F)

    @available(*, deprecated, renamed: "UIColor.grey.g29")
    static let grey29: UIColor = UIColor(rgb: 0x292929)

    @available(*, deprecated, renamed: "UIColor.grey.gEEE")
    static let greyEEE: UIColor = UIColor(rgb: 0xeeeeee)

    @available(*, deprecated, renamed: "UIColor.grey.middleGrey")
    static let middleGrey: UIColor = .init(white: 0.8, alpha: 1.0)
}
