// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "VHPublish_SPM",
    platforms: [
        .iOS(.v12)
    ],
    dependencies: [
        .package(
            url: "https://github.com/Tencent-RTC/Professional_SwiftPM.git",
            exact: "13.7.21978"
        )
    ],
    products: [
        .library(
            name: "VHPublish_SPM",
            targets: ["VHPublishWrapper"]
        )
    ],
    targets: [
        .binaryTarget(
            name: "VHLSSV2",
            url: "https://github.com/vhall/VHYun_SDK_Publish_iOS_SPM/releases/download/3.3.2/VHLSSV2.xcframework.zip",
            checksum: "ba91ef54ca5195c1b1b54c821c5c13ec4f0c6cbe7eef2b4a68cd04e6cea13800"
        ),
        .target(
            name: "VHPublishWrapper",
            dependencies: [
                "VHLSSV2",
                .product(name: "TXLiteAVSDK_Professional", package: "Professional_SwiftPM"),
                .product(name: "TXFFmpeg", package: "Professional_SwiftPM"),
                .product(name: "TXSoundTouch", package: "Professional_SwiftPM")
            ],
            path: "Sources/VHPublishWrapper"
        )
    ]
)