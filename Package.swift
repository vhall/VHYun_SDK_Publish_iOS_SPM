// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "VHPublish_SPM",
    platforms: [
        .iOS(.v12)
    ],
    products: [
        .library(name: "VHPublish_SPM",targets:["VHLSSV2"])
    ],
    targets: [
        .binaryTarget(
            name: "VHLSSV2",
            url: "https://github.com/vhall/VHYun_SDK_Publish_iOS_SPM/releases/download/3.3.4/VHLSSV2.xcframework.zip",
            checksum: "ba91ef54ca5195c1b1b54c821c5c13ec4f0c6cbe7eef2b4a68cd04e6cea13800"
        )
    ]
)