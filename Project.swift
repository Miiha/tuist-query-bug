import ProjectDescription
import ProjectDescriptionHelpers

let project = Project(
    name: "App",
    organizationName: Configuration.organizationName,
    targets: [
        .appTarget(dependencies: [
            .target(name: "FeatureA"),
            .target(name:"FeatureB"),
            .target(name:"FeatureC"),
        ]),
        .target(
            name: "FeatureA",
            dependencies: [
                .target(name: "FeatureB"),
                .external(name: "ComposableArchitecture"),
            ]
        ),
        .testTarget(
            name: "FeatureATests",
            dependencies: [
                .target(name: "FeatureA"),
            ]
        ),
        .target(
            name: "FeatureB",
        ),
        .testTarget(
            name: "FeatureBTests",
            dependencies: [
                .target(name: "FeatureB"),
            ]
        ),
        .target(
            name: "FeatureC",
            tags: ["c"],
            dependencies: [
                .external(name: "ComposableArchitecture"),
            ]
        ),
        .testTarget(
            name: "FeatureCTests",
            dependencies: [
                .target(name: "FeatureC"),
            ]
        ),
    ]
)
