// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "eu-2016-679",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "EU 2016 679", targets: ["EU 2016 679"])
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/eu", branch: "main")
    ],
    targets: [
        .target(
            name: "EU 2016 679",
            dependencies: [
                .product(name: "EU", package: "eu")
            ]
        ),
        .testTarget(
            name: "EU 2016 679 Tests",
            dependencies: [
                .target(name: "EU 2016 679")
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
