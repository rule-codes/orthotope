// swift-tools-version: 6.4
import PackageDescription

let package = Package(
    name: "orthotope",
    platforms: [.macOS(.v27), .iOS(.v27), .tvOS(.v27), .watchOS(.v27), .visionOS(.v27)],
    products: [.library(name: "Orthotope", targets: ["Orthotope"])],
    traits: [
        .trait(name: "Boundary", description: "Boundary integration")
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/vector", branch: "main"),
        .package(url: "https://github.com/rule-codes/segment", branch: "main"),
        .package(url: "https://github.com/rule-codes/translation", branch: "main"),
        .package(url: "https://github.com/rule-codes/coordinate", branch: "main"),
        .package(url: "https://github.com/rule-codes/displacement", branch: "main"),
        .package(
            url: "https://github.com/rule-codes/affine",
            branch: "main",
            traits: [.trait(name: "Tagged", condition: .when(traits: ["Boundary"])), .trait(name: "Vector", condition: .when(traits: ["Boundary"]))]
        ),
        .package(url: "https://github.com/rule-codes/boundary", branch: "main"),
        .package(url: "https://github.com/rule-codes/size", branch: "main"),
        .package(url: "https://github.com/rule-codes/point", branch: "main", traits: [.trait(name: "Affine", condition: .when(traits: ["Boundary"]))]),
        .package(url: "https://github.com/rule-codes/tagged", branch: "main"),
        .package(url: "https://github.com/rule-codes/standard-library-extensions", branch: "main"),
    ],
    targets: [
        .target(
            name: "Orthotope",
            dependencies: [
                .product(name: "Vector", package: "vector"),
                .product(name: "Tagged", package: "tagged", condition: .when(traits: ["Boundary"])),
                .product(name: "Segment", package: "segment", condition: .when(traits: ["Boundary"])),
                .product(name: "Translation", package: "translation", condition: .when(traits: ["Boundary"])),
                .product(name: "Coordinate", package: "coordinate", condition: .when(traits: ["Boundary"])),
                .product(name: "Displacement", package: "displacement", condition: .when(traits: ["Boundary"])),
                .product(name: "Affine", package: "affine", condition: .when(traits: ["Boundary"])),
                .product(name: "Boundary", package: "boundary", condition: .when(traits: ["Boundary"])),
                .product(name: "Size", package: "size"),
                .product(name: "Point", package: "point"),
            ]
        ),
        .testTarget(
            name: "Orthotope Tests",
            dependencies: [
                .target(name: "Orthotope"),
                .product(name: "Tagged", package: "tagged"),
                .product(name: "Standard Library Extensions Test Support", package: "standard-library-extensions", condition: .when(traits: ["Boundary"])),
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
