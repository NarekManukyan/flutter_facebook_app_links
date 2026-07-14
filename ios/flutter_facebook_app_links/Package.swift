// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "flutter_facebook_app_links",
    platforms: [
        .iOS(.v13)
    ],
    products: [
        // If the plugin name contains "_", the library name must use "-".
        .library(name: "flutter-facebook-app-links", targets: ["flutter_facebook_app_links"])
    ],
    dependencies: [
        // Same package + range as facebook_app_events so SwiftPM resolves a
        // single shared copy of the Facebook SDK (no duplicate FBSDKCoreKit).
        .package(url: "https://github.com/facebook/facebook-ios-sdk.git", "18.0.0"..<"19.0.0")
    ],
    targets: [
        .target(
            name: "flutter_facebook_app_links",
            dependencies: [
                .product(name: "FacebookCore", package: "facebook-ios-sdk")
            ]
        )
    ]
)
