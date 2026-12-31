// swift-tools-version:6.0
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
            targets: ["VHLSSV2"]
        ),
        .library(
            name: "VHPublish_SPM_Depend",
            targets: ["Professional_SwiftPM"]
        )
    ],
    targets: [
        .binaryTarget(
            name: "VHLSSV2",
            url: "https://github.com/vhall/VHYun_SDK_Publish_iOS_SPM/releases/download/3.3.11/VHLSSV2.xcframework.zip",
            checksum: "cfb0f11a446d439d4c9ba8c627c75a0c3f3201e0ba2222350b074a42f83d48c2"
        )
    ]
)