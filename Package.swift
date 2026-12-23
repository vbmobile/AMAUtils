// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "AMAUtils",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        .library(
            name: "AMAUtils",
            targets: ["AMAUtilsWrapper"]),
    ],
    dependencies: [
        .package(url: "https://github.com/vbmobile/AMANetworkClient", .upToNextMinor(from: "7.0.4"))
    ],
    targets: [
        .binaryTarget(
            name: "AMAUtils",
            url: "https://vbmobileidstorage.blob.core.windows.net/1a-ios/AMAUtils/AMAUtils-3.1.1.zip",
            checksum: "4f231b174d38edfec49a92dd07d818e9cc647d338c0341a982a02b45c6d07f43"
        ),
        .target(
            name: "AMAUtilsWrapper",
            dependencies: [
                .target(name: "AMAUtils"),
                .product(name: "AMANetworkClient", package: "AMANetworkClient"),
            ],
            path: "Sources",
            sources: ["dummy.swift"]
        )
    ],
    swiftLanguageModes: [.v5]
)
