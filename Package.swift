// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "CloudXVungleAdapter",
    platforms: [
        .iOS(.v13),
    ],
    products: [
        .library(
            name: "CloudXVungleAdapter",
            targets: ["CloudXVungleAdapterPackage"]
        ),
    ],
    dependencies: [
        .package(
            url: "https://github.com/cloudx-io/cloudx-ios-swift-package-core.git",
            from: "3.9.1"
        ),
        .package(
            url: "https://github.com/Vungle/VungleAdsSDK-SwiftPackageManager.git",
            exact: "7.8.1"
        ),
    ],
    targets: [
        .binaryTarget(
            name: "CloudXVungleAdapter",
            url: "https://github.com/cloudx-io/cloudx-ios-swift-package-adapter-vungle/releases/download/binary/7080100.0.0/CloudXVungleAdapter.xcframework.zip",
            checksum: "fb522c3444f2246f85b71314f157e648d96f19cbb41ab1e9a73492561aa68960"
        ),
        .target(
            name: "CloudXVungleAdapterPackage",
            dependencies: [
                "CloudXVungleAdapter",
                .product(name: "CloudXCore", package: "cloudx-ios-swift-package-core"),
                .product(name: "VungleAdsSDK", package: "vungleadssdk-swiftpackagemanager"),
            ]
        ),
        .testTarget(
            name: "CloudXVungleAdapterSwiftTests",
            dependencies: ["CloudXVungleAdapterPackage"],
            linkerSettings: [.unsafeFlags(["-Xlinker", "-ObjC"])]
        ),
        .testTarget(
            name: "CloudXVungleAdapterObjCTests",
            dependencies: ["CloudXVungleAdapterPackage"],
            linkerSettings: [.unsafeFlags(["-Xlinker", "-ObjC"])]
        ),
    ]
)
