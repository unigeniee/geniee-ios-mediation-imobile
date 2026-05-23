// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "GenieeMediationiMobile",
    platforms: [.iOS(.v13)],
    products: [
        .library(
            name: "GenieeMediationiMobile",
            targets: ["GenieeMediationiMobileTarget"]
        )
    ],
    dependencies: [
        .package(
            url: "https://github.com/unigeniee/swift-package-manager-geniee-ios-sdk.git",
            from: "8.4.3"
        )
    ],
    targets: [
        .target(
            name: "GenieeMediationiMobileTarget",
            dependencies: [
                "GenieeMediationiMobile",
                "ImobileSdkAds",
                .product(name: "GNAdSDK", package: "swift-package-manager-geniee-ios-sdk")
            ],
            path: "Sources/GenieeMediationiMobileTarget"
        ),
        .binaryTarget(
            name: "GenieeMediationiMobile",
            url: "https://github.com/unigeniee/geniee-ios-mediation-imobile/releases/download/8.4.100/GenieeMediationiMobile.8.4.1.0.zip",
            checksum: "ff83285ee4c2e970a2ff67895cc15563705372e5b0b110910f359e328b83aa66"
        ),
        .binaryTarget(
            name: "ImobileSdkAds",
            url: "https://github.com/imobile/adnw-sdk-ios/releases/download/v2.3.4/ImobileSdkAds.xcframework.zip",
            checksum: "6085707cdbc5520b4c61df617f372ca60102b13c34485ba7205323a8cc966dc7"
        )
    ]
)
