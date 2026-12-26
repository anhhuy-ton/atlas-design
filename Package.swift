// swift-tools-version: 6.3

import PackageDescription

let package = Package(
    name: "AtlasDesign",
    platforms: [
        .iOS(.v17)
    ],
    products: [
        .library(
            name: "AtlasDesign",
            targets: ["AtlasDesign"]
        ),
    ],
    targets: [
        .target(
            name: "AtlasDesign"
        ),
        .testTarget(
            name: "AtlasDesignTests",
            dependencies: ["AtlasDesign"]
        ),
    ],
    swiftLanguageModes: [.v6]
)
