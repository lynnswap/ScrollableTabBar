// swift-tools-version: 6.4

import PackageDescription

let strictSwiftSettings: [SwiftSetting] = [
    .swiftLanguageMode(.v6),
    .defaultIsolation(nil),
    .strictMemorySafety(),
]

let package = Package(
    name: "ScrollableTabBarProductContract",
    platforms: [
        .iOS("18.4"),
    ],
    dependencies: [
        .package(name: "ScrollableTabBar", path: ".."),
    ],
    targets: [
        .testTarget(
            name: "ScrollableTabBarProductContractTests",
            dependencies: [
                .product(
                    name: "ScrollableTabBar",
                    package: "ScrollableTabBar"
                ),
            ],
            swiftSettings: strictSwiftSettings
        ),
    ]
)
