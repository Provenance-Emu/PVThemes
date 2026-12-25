#!/usr/bin/env bash
set -euo pipefail
: "${GITHUB_REF_NAME:?Supply the published version tag}"
client=$(mktemp -d)
cd "$client"
mkdir -p Tests/ConsumerTests
cat > Package.swift <<EOF
// swift-tools-version:6.0
import PackageDescription
let package = Package(name: "Consumer", platforms: [.iOS(.v17)], dependencies: [
    .package(url: "https://github.com/Provenance-Emu/PVThemes.git", exact: "$GITHUB_REF_NAME")
], targets: [
    .testTarget(name: "ConsumerTests", dependencies: [.product(name: "PVThemes", package: "PVThemes")])
])
EOF
cat > Tests/ConsumerTests/BinaryTests.swift <<'EOF'
import XCTest
import UIKit
import PVThemes

final class BinaryTests: XCTestCase {
    func testBinaryResources() {
        XCTAssertEqual(UIColor.CGA.allCases.count, 14)
        XCTAssertEqual(UIColor.ConsoleColors.allCases.count, 16)
    }
}
EOF
# Tag events can arrive before GitHub has made the assets public.
for attempt in {1..10}; do
    if swift package resolve; then break; fi
    sleep 15
done
udid=$(xcrun simctl list devices available -j | jq -er '[.devices[] | .[] | select(.name | startswith("iPhone"))][0].udid')
xcodebuild test -skipMacroValidation -scheme Consumer-Package -destination "id=$udid" \
    -derivedDataPath "$client/dd" CODE_SIGNING_ALLOWED=NO
find "$client/dd/Build/Products/Debug-iphonesimulator" -name PVThemes.framework | grep .
find "$client/dd/Build/Products/Debug-iphonesimulator/ConsumerTests.xctest" -path '*PVThemesPrivacy.bundle/PrivacyInfo.xcprivacy' | grep .
