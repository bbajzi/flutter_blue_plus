// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "flutter_blue_plus",
    platforms: [
        .iOS("12.0"),
    ],
    products: [
        .library(name: "flutter-blue-plus", targets: ["flutter_blue_plus"])
    ],
    dependencies: [
        .package(name: "FlutterFramework", path: "../FlutterFramework")
    ],
    targets: [
        .target(
            name: "flutter_blue_plus",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework")
            ],
            cSettings: [
                .headerSearchPath("include/flutter_blue_plus")
            ],
            linkerSettings: [
                .linkedFramework("CoreBluetooth")
            ]
        )
    ]
)
