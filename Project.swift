import ProjectDescription

let project = Project(
    name: "InterviewTrainer",
    organizationName: "RonaldoSwift",
    targets: [
        .target(
            name: "InterviewTrainer",
            destinations: .iOS,
            product: .app,
            bundleId: "com.ronaldoswift.interviewtrainer",
            deploymentTargets: .iOS("15.0"),
            infoPlist: .extendingDefault(with: [
                "NSAppTransportSecurity": .dictionary([
                    "NSAllowsLocalNetworking": .boolean(true),
                ]),
                "NSLocalNetworkUsageDescription": .string(
                    "InterviewTrainer se conecta al backend de desarrollo en la red local."
                ),
            ]),
            sources: ["InterviewTrainer/Sources/**/*.swift"],
            resources: ["InterviewTrainer/Resources/**"],
            dependencies: [
                .target(name: "Home"),
                .target(name: "Ajustes"),
                .target(name: "Configuration"),
                .target(name: "Exam"),
                .target(name: "Results"),
                .target(name: "Resumen"),
                .target(name: "Historial"),
                .target(name: "RevisionRespuestas"),
            ]
        ),
        .target(
            name: "Home",
            destinations: .iOS,
            product: .framework,
            bundleId: "com.ronaldoswift.interviewtrainer.home",
            deploymentTargets: .iOS("15.0"),
            sources: ["Home/Sources/**/*.swift"],
            resources: ["Home/Resources/**"],
            dependencies: []
        ),
        .target(
            name: "HomeTests",
            destinations: .iOS,
            product: .unitTests,
            bundleId: "com.ronaldoswift.interviewtrainer.hometests",
            deploymentTargets: .iOS("15.0"),
            sources: ["Home/Tests/**"],
            dependencies: [
                .target(name: "Home"),
            ]
        ),
        .target(
            name: "Ajustes",
            destinations: .iOS,
            product: .framework,
            bundleId: "com.ronaldoswift.interviewtrainer.ajustes",
            deploymentTargets: .iOS("15.0"),
            sources: ["Practice/Sources/**/*.swift"],
            resources: ["Practice/Resources/**"],
            dependencies: []
        ),
        .target(
            name: "AjustesTests",
            destinations: .iOS,
            product: .unitTests,
            bundleId: "com.ronaldoswift.interviewtrainer.ajustestests",
            deploymentTargets: .iOS("15.0"),
            sources: ["Practice/Tests/**"],
            dependencies: [
                .target(name: "Ajustes"),
            ]
        ),
        .target(
            name: "Configuration",
            destinations: .iOS,
            product: .framework,
            bundleId: "com.ronaldoswift.interviewtrainer.configuration",
            deploymentTargets: .iOS("15.0"),
            sources: ["Configuration/Sources/**/*.swift"],
            resources: ["Configuration/Resources/**"],
            dependencies: [
                .target(name: "Ajustes"),
                .target(name: "Home"),
            ]
        ),
        .target(
            name: "Exam",
            destinations: .iOS,
            product: .framework,
            bundleId: "com.ronaldoswift.interviewtrainer.exam",
            deploymentTargets: .iOS("15.0"),
            sources: ["Exam/Sources/**/*.swift"],
            resources: ["Exam/Resources/**"],
            dependencies: [
                .target(name: "Ajustes"),
            ]
        ),
        .target(
            name: "Results",
            destinations: .iOS,
            product: .framework,
            bundleId: "com.ronaldoswift.interviewtrainer.results",
            deploymentTargets: .iOS("15.0"),
            sources: ["Results/Sources/**/*.swift"],
            resources: ["Results/Resources/**"],
            dependencies: [
                .target(name: "Ajustes"),
                .target(name: "Resumen"),
                .target(name: "Historial"),
            ]
        ),
        .target(
            name: "Resumen",
            destinations: .iOS,
            product: .framework,
            bundleId: "com.ronaldoswift.interviewtrainer.resumen",
            deploymentTargets: .iOS("15.0"),
            sources: ["Resumen/Sources/**/*.swift"],
            resources: ["Resumen/Resources/**"],
            dependencies: [
                .target(name: "RevisionRespuestas"),
            ]
        ),
        .target(
            name: "Historial",
            destinations: .iOS,
            product: .framework,
            bundleId: "com.ronaldoswift.interviewtrainer.historial",
            deploymentTargets: .iOS("15.0"),
            sources: ["Historial/Sources/**/*.swift"],
            resources: ["Historial/Resources/**"],
            dependencies: [
                .target(name: "Resumen"),
            ]
        ),
        .target(
            name: "RevisionRespuestas",
            destinations: .iOS,
            product: .framework,
            bundleId: "com.ronaldoswift.interviewtrainer.revisionrespuestas",
            deploymentTargets: .iOS("15.0"),
            sources: ["RevisionRespuestas/Sources/**/*.swift"],
            resources: ["RevisionRespuestas/Resources/**"],
            dependencies: []
        ),
        .target(
            name: "InterviewTrainerTests",
            destinations: .iOS,
            product: .unitTests,
            bundleId: "com.ronaldoswift.interviewtrainer.tests",
            deploymentTargets: .iOS("15.0"),
            sources: ["InterviewTrainerTests/Sources/**"],
            dependencies: [
                .target(name: "InterviewTrainer"),
            ]
        ),
    ]
)
