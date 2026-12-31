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
            url: "https://github.com/vhall/VHYun_SDK_Publish_iOS_SPM/releases/download/3.3.8/VHLSSV2.xcframework.zip",
            checksum: "cfb0f11a446d439d4c9ba8c627c75a0c3f3201e0ba2222350b074a42f83d48c2"
        ),
        .target(
            name: "VHPublishWrapper",
            dependencies: [
                "VHLSSV2",
                .product(
                    name: "Professional_SwiftPM",
                    package: "Professional_SwiftPM"
                )
            ],
            sources:["VHPublishWrapper.swift"]
        )
    ]
)
