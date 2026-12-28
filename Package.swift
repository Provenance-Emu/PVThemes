// swift-tools-version:6.0
// The swift-tools-version declares the minimum version of Swift required to build this package.
import Foundation
import PackageDescription

// The binary covers iOS, tvOS, their simulators and Mac Catalyst.
let prebuilt = ProcessInfo.processInfo.environment["PV_THEMES_BINARY"] == "1"
let modules = prebuilt ? ["PVThemesLink"] : ["PVThemes"]

let package = Package(
    name: "PVThemes",
    platforms: prebuilt ? [.iOS(.v17), .tvOS(.v17), .macCatalyst(.v17)] : [
        .iOS(.v17),
        .tvOS(.v17),
        .watchOS(.v9),
        .macOS(.v14),
        .macCatalyst(.v17),
        .visionOS(.v1)
    ],
    products: [
        .library(
            name: "PVThemes",
            targets: modules),
         .library(
             name: "PVThemes-Dynamic",
             type: .dynamic,
             targets: modules),
         .library(
             name: "PVThemes-Static",
             type: .static,
             targets: modules)
    ],

    dependencies: [
        .package(url: "https://github.com/Provenance-Emu/PVLogging.git", .upToNextMinor(from: "1.0.1")),
        .package(url: "https://github.com/Provenance-Emu/PVCoreSDK.git", revision: "d5d70abd130d17c94cae0d6bb0a95831d31c5f1e"),

        .package(url: "https://github.com/JoeMatt/HexColors.git", revision: "aeb67ac2a893606f5ec4f4a4a7dd1a9f1697c220"),
    ],

    // MARK: - Targets
    targets: (prebuilt ? [
        .binaryTarget(
            name: "PVThemes",
            url: "https://github.com/Provenance-Emu/PVThemes/releases/download/1.0.0/PVThemes.xcframework.zip",
            checksum: "d6ac0c6f04683af9fa753f199f8a723d0c0303dffd84774df4bc487cfe0ebe32"
        ),
        .target(name: "PVThemesPrivacy", resources: [.copy("PrivacyInfo.xcprivacy")]),
        .target(
            name: "PVThemesLink",
            dependencies: [
                "PVThemes",
                "PVThemesPrivacy",
                "PVLogging",
                .product(name: "PVSettings", package: "PVCoreSDK"),
                "HexColors",
            ]
        )
    ] : [
        // MARK: - PVThemes
        .target(
            name: "PVThemes",
            dependencies: [
                "PVLogging",
                .product(name: "PVSettings", package: "PVCoreSDK"),
                "HexColors",
            ],
            resources: [.copy("PrivacyInfo.xcprivacy")],
            linkerSettings: [
                .linkedFramework("UIKit", .when(platforms: [.iOS, .tvOS, .macCatalyst, .visionOS, .watchOS])),
                .linkedFramework("AppKit", .when(platforms: [.macOS])),
                .linkedFramework("SwiftUI")
            ]
        ),

        // MARK: - Tests
        .testTarget(
            name: "PVThemesTests",
            dependencies: [
                "PVThemes"
            ]
        )
    ]),
    swiftLanguageModes: [.v5, .v6],
    cLanguageStandard: .gnu11,
    cxxLanguageStandard: .gnucxx20
)
