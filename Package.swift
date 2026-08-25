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
    targets: [
        .binaryTarget(
            name: "AMAUtils",
            url: "https://vbmobileidstorage.blob.core.windows.net/ios/AMAUtils/AMAUtils-3.0.5.zip",
            checksum: "7079b910c3c96847f720ed6bd360a823c2dd3a63dd0d088cb8dde5896fbfdc0c"
        ),
        .target(
            name: "AMAUtilsWrapper",
            dependencies: [
                .target(name: "AMAUtils"),
            ],
            path: "Sources",
            sources: ["dummy.swift"]
        )
    ],
    swiftLanguageModes: [.v5]
)
