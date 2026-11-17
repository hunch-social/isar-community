// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

// Added for the Hunch app's iOS Swift Package Manager migration; the podspec
// points at the same sources so CocoaPods builds keep working. The plugin's
// Swift registrant is a no-op and this fork does not ship isar.xcframework,
// so there is no binary target here.

import PackageDescription

let package = Package(
    name: "isar_flutter_libs",
    platforms: [
        .iOS("12.0"),
    ],
    products: [
        .library(name: "isar-flutter-libs", targets: ["isar_flutter_libs"])
    ],
    dependencies: [
        .package(name: "FlutterFramework", path: "../FlutterFramework")
    ],
    targets: [
        .target(
            name: "isar_flutter_libs",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework")
            ],
            resources: [
                .process("Resources/PrivacyInfo.xcprivacy"),
            ]
        )
    ]
)
