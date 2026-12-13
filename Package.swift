// swift-tools-version: 6.3

import PackageDescription

let package = Package(
    name: "MoonStyle",
    platforms: [
        .iOS(.v17)
    ],
    products: [
        .library(
            name: "MoonStyle",
            targets: ["MoonStyle"]
        ),
    ],
    targets: [
        .target(
            name: "MoonStyle"
        ),
        .testTarget(
            name: "MoonStyleTests",
            dependencies: ["MoonStyle"]
        ),
    ],
    swiftLanguageModes: [.v6]
)
