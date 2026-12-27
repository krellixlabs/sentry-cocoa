// swift-tools-version:6.0
// Krellix's copy of sentry-cocoa: only the static `Sentry` library, from the unchanged file of
// Sentry's own 9.38.0 release, kept here so that a build needs nothing from getsentry.
import PackageDescription

let package = Package(
    name: "Sentry",
    platforms: [.iOS(.v15), .macOS(.v12), .tvOS(.v15), .watchOS(.v9), .visionOS(.v1)],
    products: [.library(name: "Sentry", targets: ["Sentry", "SentryCppHelper"])],
    targets: [
        .binaryTarget(name: "Sentry", path: "Sentry.xcframework.zip"),
        .target(name: "SentryCppHelper", path: "Sources/SentryCppHelper", linkerSettings: [.linkedLibrary("c++")])
    ]
)
