// swift-tools-version: 5.10
@preconcurrency import PackageDescription

let package = Package(
    name: "App",
    dependencies: [
        .package(url: "https://github.com/Alamofire/Alamofire", from: "5.0.0"),
        .package(url: "https://github.com/pointfreeco/swift-composable-architecture", exact: "1.19.1"),
    ]
)
