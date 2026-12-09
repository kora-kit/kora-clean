// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "brick_clean_media",
    platforms: [
        .iOS("15.0")
    ],
    products: [
        .library(name: "brick-clean-media", targets: ["brick_clean_media"])
    ],
    dependencies: [
        .package(name: "FlutterFramework", path: "../FlutterFramework")
    ],
    targets: [
        .target(
            name: "brick_clean_media",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework")
            ],
            resources: [
                .process("PrivacyInfo.xcprivacy")
            ]
        )
    ]
)
