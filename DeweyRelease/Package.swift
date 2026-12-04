// swift-tools-version: 6.0

import PackageDescription

let package = Package(
    name: "DeweyRelease",
    platforms: [
        .macOS(.v15),
    ],
    products: [
        .executable(name: "dewey-release", targets: ["DeweyRelease"]),
    ],
    dependencies: [
        .package(url: "https://github.com/sashaweiss/allez.git", branch: "main"),
        .package(url: "https://github.com/apple/swift-argument-parser.git", from: "1.5.0"),
    ],
    targets: [
        .executableTarget(
            name: "DeweyRelease",
            dependencies: [
                .product(name: "AllezKit", package: "allez"),
                .product(name: "ArgumentParser", package: "swift-argument-parser"),
            ],
        ),
        .testTarget(name: "DeweyReleaseTests", dependencies: ["DeweyRelease"]),
    ],
)
