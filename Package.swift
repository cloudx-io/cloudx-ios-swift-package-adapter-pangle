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
            exact: "8.1.0-release.6"
        ),
    ],
    targets: [
        .binaryTarget(
            name: "CloudXPangleAdapter",
            url: "https://github.com/cloudx-io/cloudx-ios-swift-package-adapter-pangle/releases/download/binary/8010006.0.0/CloudXPangleAdapter.xcframework.zip",
            checksum: "7114903b1b83c2dcfa612d71a1bb6634bffc6d13c7c9353507362ba6b66f46c7"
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
