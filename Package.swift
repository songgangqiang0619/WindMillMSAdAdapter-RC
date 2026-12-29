// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "WindMillMSAdAdapter",
    platforms: [.iOS("12.0")],
    products: [
        .library(name: "MSAdAdapter", targets: ["MSAdAdapterSupport"])
    ],
    dependencies: [
        .package(url: "https://github.com/songgangqiang0619/WindMillSDK-RC-spm.git", exact: "5.12.3"),
        .package(url: "https://git.adxdata.com/meishu/MSMobAdSDK-SPM.git", exact: "2.7.28-release.0")
    ],
    targets: [
        .binaryTarget(name: "WindMillMSAdAdapter", url: "https://sdkres.sigmob.cn/ToBid/ios/spm/rc/sha256/9e33a9dd9cfc8224a54ed11a9a93bac2bb9bc359a302bcc3d294df2b974583c7/WindMillMSAdAdapter.xcframework.zip", checksum: "9e33a9dd9cfc8224a54ed11a9a93bac2bb9bc359a302bcc3d294df2b974583c7"),
        .target(name: "MSAdAdapterSupport", dependencies: [
            .target(name: "WindMillMSAdAdapter"),
            .product(name: "ToBidSDK", package: "windmillsdk-rc-spm"),
            .product(name: "MSMobAdSDK", package: "msmobadsdk-spm")
        ])
    ]
)
