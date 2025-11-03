// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "iOSDebuggingPractice",
    platforms: [
        .iOS(.v16), .macOS(.v13)
    ],
    products: [
        .library(name: "BuggyCore", targets: ["BuggyCore"]),
        .library(name: "BuggyNetworking", targets: ["BuggyNetworking"]),
        .library(name: "BuggyMemory", targets: ["BuggyMemory"]),
        .library(name: "BuggySwiftUI", targets: ["BuggySwiftUI"]),
    ],
    targets: [
        .target(name: "BuggyCore"),
        .target(name: "BuggyNetworking"),
        .target(name: "BuggyMemory"),
        .target(name: "BuggySwiftUI", dependencies: ["BuggyCore"]),
        .testTarget(name: "BuggyCoreTests", dependencies: ["BuggyCore"]),
        .testTarget(name: "BuggyNetworkingTests", dependencies: ["BuggyNetworking"]),
        .testTarget(name: "BuggyMemoryTests", dependencies: ["BuggyMemory"]),
        .testTarget(name: "BuggySwiftUITests", dependencies: ["BuggySwiftUI"]),
    ]
)
