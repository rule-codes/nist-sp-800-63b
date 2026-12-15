// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "nist-sp-800-63b",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "NIST SP 800-63B", targets: ["NIST SP 800-63B"])
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/cardinal", branch: "main"),
        .package(url: "https://github.com/rule-codes/nist-sp-800", branch: "main"),
    ],
    targets: [
        .target(
            name: "NIST SP 800-63B",
            dependencies: [
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "NIST SP 800", package: "nist-sp-800"),
            ]
        ),
        .testTarget(
            name: "NIST SP 800-63B Tests",
            dependencies: [
                .target(name: "NIST SP 800-63B")
            ]
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .strictMemorySafety(),
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableExperimentalFeature("Lifetimes"),
            .treatAllWarnings(as: .error),
        ]
}
