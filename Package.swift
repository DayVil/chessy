// swift-tools-version: 6.3

import PackageDescription

let package = Package(
    name: "Chessy",
    platforms: [
        .macOS(.v26)
    ],
    products: [
        .library(
            name: "Chessy",
            targets: ["Chessy"]
        )
    ],
    targets: [
        .target(
            name: "Chessy"
        ),
        .testTarget(
            name: "ChessyTests",
            dependencies: ["Chessy"]
        ),
    ],
    swiftLanguageModes: [.v6]
)
