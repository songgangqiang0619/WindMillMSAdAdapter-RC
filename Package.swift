// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "WindMillMSAdAdapter",
    platforms: [.iOS("12.0")],
    products: [
        .library(name: "MSAdAdapter", targets: ["MSAdAdapterSupport"])
    ],
    dependencies: [
        .package(url: "https://github.com/songgangqiang0619/WindMillSDK-RC.git", exact: "5.12.4"),
        .package(url: "https://git.adxdata.com/meishu/MSMobAdSDK-SPM.git", exact: "2.7.29-release.0")
    ],
    targets: [
        .binaryTarget(name: "WindMillMSAdAdapter", url: "https://sdkres.sigmob.cn/ToBid/ios/spm/rc/sha256/78e086856ce4f29bf44397dcd0e950aaba0e4a77d5114cadc714d3753ddb53df/WindMillMSAdAdapter.xcframework.zip", checksum: "78e086856ce4f29bf44397dcd0e950aaba0e4a77d5114cadc714d3753ddb53df"),
        .target(name: "MSAdAdapterSupport", dependencies: [
            .target(name: "WindMillMSAdAdapter"),
            .product(name: "ToBidSDK", package: "windmillsdk-rc"),
            .product(name: "MSMobAdSDK", package: "msmobadsdk-spm")
        ])
    ]
)
