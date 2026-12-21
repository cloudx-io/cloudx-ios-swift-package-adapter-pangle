// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "CloudXPangleAdapter",
    platforms: [
        .iOS(.v13),
    ],
    products: [
        .library(
            name: "CloudXPangleAdapter",
            targets: ["CloudXPangleAdapterPackage"]
        ),
    ],
    dependencies: [
        .package(
            url: "https://github.com/cloudx-io/cloudx-ios-swift-package-core.git",
            from: "3.9.1"
        ),
        .package(
            url: "https://github.com/bytedance/AdsGlobalPackage.git",
            exact: "8.5.0-release.5"
        ),
    ],
    targets: [
        .binaryTarget(
            name: "CloudXPangleAdapter",
            url: "https://github.com/cloudx-io/cloudx-ios-swift-package-adapter-pangle/releases/download/binary/8050005.0.0/CloudXPangleAdapter.xcframework.zip",
            checksum: "c60549a93247b736503343dd7c8185bf3f73277d188958e220f1b8829cc9a44d"
        ),
        .target(
            name: "CloudXPangleAdapterPackage",
            dependencies: [
                "CloudXPangleAdapter",
                .product(name: "CloudXCore", package: "cloudx-ios-swift-package-core"),
                .product(name: "AdsGlobalPackage", package: "adsglobalpackage"),
            ]
        ),
        .testTarget(
            name: "CloudXPangleAdapterSwiftTests",
            dependencies: ["CloudXPangleAdapterPackage"],
            linkerSettings: [.unsafeFlags(["-Xlinker", "-ObjC"])]
        ),
        .testTarget(
            name: "CloudXPangleAdapterObjCTests",
            dependencies: ["CloudXPangleAdapterPackage"],
            linkerSettings: [.unsafeFlags(["-Xlinker", "-ObjC"])]
        ),
    ]
)
