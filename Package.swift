// swift-tools-version: 6.3

import PackageDescription

let package = Package(
    name: "MoonUI",
    platforms: [
        .iOS(.v17)
    ],
    products: [
        .library(
            name: "MoonUI",
            targets: ["MoonUI"]
        ),
    ],
    targets: [
        .target(
            name: "MoonUI"
        ),
        .testTarget(
            name: "MoonUITests",
            dependencies: ["MoonUI"]
        ),
    ],
    swiftLanguageModes: [.v6]
)
