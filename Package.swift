// swift-tools-version: 6.0

import PackageDescription

let package = Package(
    name: "core-bluetooth-testable",
    platforms: [
        .iOS(.v13),
        .macOS(.v14),
        .watchOS(.v6),
        .visionOS(.v1),
        .tvOS(.v13),
    ],
    products: [
        .library(
            name: "CoreBluetoothTestable",
            targets: ["CoreBluetoothTestable"]
        ),
        .library(
            name: "CoreBluetoothStub",
            targets: ["CoreBluetoothStub"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/Kuniwak/swift-logger.git", .upToNextMajor(from: "3.0.0")),
        .package(url: "https://github.com/Kuniwak/MirrorDiffKit.git", .upToNextMajor(from: "6.1.0")),
    ],
    targets: [
        .target(
            name: "CoreBluetoothTestable",
            dependencies: [
                .product(name: "Logger", package: "swift-logger"),
                "MirrorDiffKit",
            ],
            swiftSettings: SwiftSetting.allCases
        ),
        .testTarget(
            name: "CoreBluetoothTestableTests",
            dependencies: [
                "CoreBluetoothTestable",
                "MirrorDiffKit",
            ],
            swiftSettings: SwiftSetting.allCases
        ),
        .target(
            name: "CoreBluetoothStub",
            dependencies: [
                "CoreBluetoothTestable",
                "MirrorDiffKit",
            ],
            swiftSettings: SwiftSetting.allCases
        ),
    ],
    // NOTE: CoreBluetooth has no Sendable annotations, so the protocols here cannot be Sendable either.
    //       In the Swift 6 language mode, every client that passes them across tasks would get warnings.
    swiftLanguageModes: [.v5]
)

extension SwiftSetting {
    /// Introduce existential `any`
    /// - Version: Swift 5.6
    /// - Since: SwiftPM 5.8
    /// - SeeAlso: [SE-0335: Introduce existential `any`](https://github.com/apple/swift-evolution/blob/main/proposals/0335-existential-any.md)
    static let existentialAny: Self = .enableUpcomingFeature("ExistentialAny")
}

extension SwiftSetting {
    public static var allCases: [Self] {
        [
            .existentialAny,
        ]
    }
}
