// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "PoiseCore",
    platforms: [.iOS(.v17)],
    products: [.library(name: "PoiseCore", targets: ["PoiseCore"])],
    targets: [
        .target(name: "PoiseCore"),
        .testTarget(name: "PoiseCoreTests", dependencies: ["PoiseCore"])
    ]
)
