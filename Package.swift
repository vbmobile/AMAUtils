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
            url: "https://vbmobileidstorage.blob.core.windows.net/1a-ios/AMAUtils/AMAUtils-3.1.0.zip",
            checksum: "0d28a37d44852a3deafa8cd0f101a4a03d7876d18071dcf4f1af4c5677f0ae24"
        ),
        .binaryTarget(
            name: "AMANetworkClient",
            url: "https://vbmobileidstorage.blob.core.windows.net/ios/AMANetworkClient/AMANetworkClient-7.0.4.zip",
            checksum: "f515d50d8d153cb106da558babac9ec422ca32fae79809bc95b0889009fe9bd8"
        ),
        .target(
            name: "AMAUtilsWrapper",
            dependencies: [
                .target(name: "AMAUtils"),
                .target(name: "AMANetworkClient"),
            ],
            path: "Sources",
            sources: ["dummy.swift"]
        )
    ],
    swiftLanguageModes: [.v5]
)
