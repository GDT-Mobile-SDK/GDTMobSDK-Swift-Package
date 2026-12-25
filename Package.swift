// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "GDTMobSDK",
    platforms: [.iOS(.v11)],
    products: [
        .library(name: "GDTMobSDK", targets: ["GDTMobSDKTarget"])
    ],
    dependencies: [],
    targets: [
        // wrapper target：binaryTarget 无法直接挂依赖与链接设置，
        // 故用一层普通 target 承载 Tquic 依赖和系统库链接声明。
        .target(
            name: "GDTMobSDKTarget",
            dependencies: [
                "GDTMobSDKBin",
                "Tquic"
            ],
            path: "GDTMobSDKTarget",
            linkerSettings: [
                .linkedLibrary("z"),
                .linkedLibrary("sqlite3"),
                .linkedLibrary("c++"),
                .linkedLibrary("c++abi"),
                .linkedFramework("StoreKit"),
                .linkedFramework("Security"),
                .linkedFramework("CoreTelephony"),
                .linkedFramework("AdSupport"),
                .linkedFramework("CoreLocation"),
                .linkedFramework("QuartzCore"),
                .linkedFramework("SystemConfiguration"),
                .linkedFramework("AVFoundation"),
                .linkedFramework("JavaScriptCore"),
                .linkedFramework("Accelerate"),
                .linkedFramework("CoreML"),
                .linkedFramework("CoreGraphics"),
                .linkedFramework("CFNetwork"),
                .linkedFramework("WebKit", .when(platforms: [.iOS]))
            ]
        ),
        .binaryTarget(
            name: "GDTMobSDKBin",
            url: "https://qzs.gdtimg.com/union/res/ios/sdk/GDTMobSDK_4.16.200_03a5289cfc919c64c9a120729d6046a2.xcframework.zip",
            checksum: "e4b5c122d379238e414fcbb78af78b7bbf4e90ce464e3fae040618d298959960"
        ),
        .binaryTarget(
            name: "Tquic",
            url: "https://qzs.gdtimg.com/union/res/ios/sdk/Tquic_4.16.200_9fbc01e806d5bf5b62d8ee4f269d0c41.xcframework.zip",
            checksum: "faa7f2c14f97233c7667a1f8da2af93b6da32a6e0e7a31f60ff36ff972f67579"
        )
    ]
)
