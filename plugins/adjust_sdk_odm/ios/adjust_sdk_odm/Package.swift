// swift-tools-version: 5.9
import PackageDescription

let package = Package(
  name: "adjust_sdk_odm",
  platforms: [
    .iOS("12.0"),
  ],
  products: [
    .library(name: "adjust-sdk-odm", targets: ["adjust_sdk_odm"]),
  ],
  dependencies: [
    .package(url: "https://github.com/adjust/ios_sdk.git", exact: "5.8.2"),
  ],
  targets: [
    .target(
      name: "adjust_sdk_odm",
      dependencies: [
        .product(name: "AdjustGoogleOdmPlugin", package: "ios_sdk"),
      ],
      path: "Sources/adjust_sdk_odm",
      publicHeadersPath: "include",
      linkerSettings: [
        .unsafeFlags(["-ObjC"]),
      ]
    ),
  ]
)
