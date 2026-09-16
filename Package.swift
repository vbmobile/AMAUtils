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
            url: "https://vbmobileidstorage.blob.core.windows.net/ios/AMAUtils/AMAUtils-3.0.8.zip",
            checksum: "aee5d9256acad2adfcf76b334f3eb4aa6e97125ca0f41714ea0142d788235e5f"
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
