// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "FocusFlow",
    platforms: [
        .iOS("16.0"),  // 从 15.0 改为 16.0
        .macOS("13.0")
    ],
    products: [
        .library(
            name: "FocusFlow",
            targets: ["FocusFlow"]
        )
    ],
    dependencies: [],
    targets: [
        .target(
            name: "FocusFlow",
            dependencies: [],
            path: "Sources"
        ),
        .testTarget(
            name: "FocusFlowTests",
            dependencies: ["FocusFlow"],
            path: "Tests"
        )
    ]
)
