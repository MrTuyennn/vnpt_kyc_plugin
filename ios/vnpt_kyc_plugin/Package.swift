// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "vnpt_kyc_plugin",
    platforms: [
        .iOS("12.0")
    ],
    products: [
        .library(name: "vnpt-kyc-plugin", targets: ["vnpt_kyc_plugin"])
    ],
    dependencies: [
        .package(name: "FlutterFramework", path: "../FlutterFramework")
    ],
    targets: [
        .target(
            name: "vnpt_kyc_plugin",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
                "eKYCLib"
            ]
        ),
        .binaryTarget(
            name: "eKYCLib",
            path: "Frameworks/eKYCLib.xcframework"
        )
    ]
)
