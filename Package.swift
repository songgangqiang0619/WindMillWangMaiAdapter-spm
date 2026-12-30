// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "WindMillWangMaiAdapter",
    platforms: [.iOS("12.0")],
    products: [
        .library(name: "WangMaiAdapter", targets: ["WangMaiAdapterSupport"])
    ],
    dependencies: [
        .package(url: "https://github.com/songgangqiang0619/WindMillSDK.git", exact: "5.12.2"),
        .package(url: "https://github.com/bofan-sdk/AdWangMaiSDK-SPM.git", exact: "8.2.4")
    ],
    targets: [
        .binaryTarget(name: "WindMillWangMaiAdapter", url: "https://sdkres.sigmob.cn/ToBid/ios/spm/product/sha256/b481257b172965aec8d9f33742f75d7ae3103246a7b3c63177273254056e1f1f/WindMillWangMaiAdapter.xcframework.zip", checksum: "b481257b172965aec8d9f33742f75d7ae3103246a7b3c63177273254056e1f1f"),
        .target(name: "WangMaiAdapterSupport", dependencies: [
            .target(name: "WindMillWangMaiAdapter"),
            .product(name: "ToBidSDK", package: "windmillsdk"),
            .product(name: "AdWangMaiSDK", package: "adwangmaisdk-spm")
        ])
    ]
)
