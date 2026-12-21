// swift-tools-version: 6.0
import PackageDescription

// Swift Package Manager support for React Native's SwiftPM autolinking
// (react-native >= 0.87). CocoaPods users are unaffected; see ScreenshotAware.podspec.
// React Native's autolinker resolves this package through
// <app>/ios/build/generated/autolinking/libs/ScreenshotAware, so the dependency
// paths below are relative to that symlink, not to this package's install directory.
let package = Package(
    name: "ScreenshotAware",
    platforms: [.iOS("15.1")],
    products: [
        .library(name: "ScreenshotAware", targets: ["ScreenshotAware"]),
    ],
    dependencies: [
        .package(name: "ReactNative", path: "../../../../xcframeworks"),
        .package(name: "React-GeneratedCode", path: "../../../ios"),
    ],
    targets: [
        .target(
            name: "ScreenshotAware",
            dependencies: [
                .product(name: "ReactHeaders", package: "ReactNative"),
                .product(name: "ReactNativeHeaders", package: "ReactNative"),
                .product(name: "ReactNativeDependenciesHeaders", package: "ReactNative"),
                .product(name: "ReactAppHeaders", package: "React-GeneratedCode"),
            ],
            path: "ios",
            publicHeadersPath: ".",
            cSettings: [
                // SwiftPM autolinking is New Architecture only; CocoaPods gets
                // this from install_modules_dependencies.
                .define("RCT_NEW_ARCH_ENABLED", to: "1"),
            ],
            cxxSettings: [
                .define("RCT_NEW_ARCH_ENABLED", to: "1"),
                // Match the configuration-dependent C++ ABI of prebuilt React Native.
                .define("DEBUG", .when(configuration: .debug)),
                .define("NDEBUG", .when(configuration: .release)),
            ],
            linkerSettings: [
                .linkedFramework("UIKit"),
                .linkedFramework("Foundation"),
            ]
        ),
    ],
    cxxLanguageStandard: .cxx20
)
