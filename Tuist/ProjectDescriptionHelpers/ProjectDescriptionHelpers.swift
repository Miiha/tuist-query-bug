import ProjectDescription

public struct Configuration {
    public static let iOSVersion = "18.0"
    public static let destinations: Set<Destination> = [.iPhone]
    public static let organizationName = "miiha.com"
    public static let baseBundleId = "com.miiha"
    public static let infoPlist = InfoPlist.default
    public static let deploymentTargets = DeploymentTargets.iOS(iOSVersion)
}

public extension Target {
    static func target(
        name: String,
        tags: [String] = [],
        dependencies: [TargetDependency] = []
    ) -> Target {
        .target(
            name: name,
            destinations: Configuration.destinations,
            product: .framework,
            bundleId: "\(Configuration.baseBundleId).\(name)",
            deploymentTargets: Configuration.deploymentTargets,
            infoPlist: Configuration.infoPlist,
            sources: ["\(name)/Sources/**"],
            dependencies: dependencies,
            metadata: .metadata(tags: tags + ["feature"])
        )
    }

    static func appTarget(
        name: String = "App",
        dependencies: [TargetDependency]
    ) -> Target {
        .target(
            name: name,
            destinations: Configuration.destinations,
            product: .app,
            bundleId: Configuration.baseBundleId,
            deploymentTargets: Configuration.deploymentTargets,
            infoPlist: Configuration.infoPlist,
            sources: ["App/Sources/**"],
            dependencies: dependencies
        )
    }

    static func testTarget(
        name: String,
        tags: [String] = [],
        dependencies: [TargetDependency] = []
    ) -> Target {
        .target(
            name: name,
            destinations: Configuration.destinations,
            product: .unitTests,
            bundleId: "\(Configuration.baseBundleId).\(name)",
            deploymentTargets: Configuration.deploymentTargets,
            infoPlist: Configuration.infoPlist,
            sources: ["\(name.replacing("Tests", with: ""))/Tests/**"],
            dependencies: dependencies,
            metadata: .metadata(tags: tags + ["test"])
        )
    }
}
