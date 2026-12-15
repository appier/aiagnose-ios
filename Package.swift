// swift-tools-version:5.7.1
import PackageDescription

// SPM distribution of Aiagnose, the crash reporter shared by Appier's iOS SDKs.
//
// The precompiled binary ships as `Aiagnose.xcframework` (a dynamic binaryTarget), so
// a host app holds one copy however many Appier SDKs it installs. Hosts don't use it directly:
// AppierAds and Aistra depend on this package with an exact version and import its
// `@_spi(Appier)` API.
let package = Package(
    name: "Aiagnose",
    platforms: [.iOS(.v13)],
    products: [
        .library(
            name: "Aiagnose",
            targets: ["AiagnoseWrapper"]
        )
    ],
    targets: [
        .binaryTarget(
            name: "Aiagnose",
            path: "Aiagnose.xcframework"
        ),
        .target(
            name: "AiagnoseWrapper",
            dependencies: [
                .target(name: "Aiagnose")
            ],
            path: "Sources/AiagnoseWrapper",
            linkerSettings: [
                .linkedFramework("Foundation"),
                .linkedFramework("UIKit"),
                .linkedLibrary("compression"),
                .linkedLibrary("c++")
            ]
        )
    ]
)
