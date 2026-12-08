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
            sources: ["Features/Home/Sources/**/*.swift"],
            resources: ["Features/Home/Resources/**"],
            dependencies: []
        ),
        .target(
            name: "HomeTests",
            destinations: .iOS,
            product: .unitTests,
            bundleId: "com.ronaldoswift.interviewtrainer.hometests",
            deploymentTargets: .iOS("15.0"),
            sources: ["Features/Home/Tests/**"],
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
            sources: ["Features/Ajustes/Sources/**/*.swift"],
            resources: ["Features/Ajustes/Resources/**"],
            dependencies: []
        ),
        .target(
            name: "AjustesTests",
            destinations: .iOS,
            product: .unitTests,
            bundleId: "com.ronaldoswift.interviewtrainer.ajustestests",
            deploymentTargets: .iOS("15.0"),
            sources: ["Features/Ajustes/Tests/**"],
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
            sources: ["Features/Configuration/Sources/**/*.swift"],
            resources: ["Features/Configuration/Resources/**"],
            dependencies: [
                .target(name: "Ajustes"),
                .target(name: "Home"),
            ]
        ),
        .target(
            name: "ConfigurationTests",
            destinations: .iOS,
            product: .unitTests,
            bundleId: "com.ronaldoswift.interviewtrainer.configurationtests",
            deploymentTargets: .iOS("15.0"),
            sources: ["Features/Configuration/Tests/**"],
            dependencies: [
                .target(name: "Configuration"),
            ]
        ),
        .target(
            name: "Exam",
            destinations: .iOS,
            product: .framework,
            bundleId: "com.ronaldoswift.interviewtrainer.exam",
            deploymentTargets: .iOS("15.0"),
            sources: ["Features/Exam/Sources/**/*.swift"],
            resources: ["Features/Exam/Resources/**"],
            dependencies: [
                .target(name: "Ajustes"),
            ]
        ),
        .target(
            name: "ExamTests",
            destinations: .iOS,
            product: .unitTests,
            bundleId: "com.ronaldoswift.interviewtrainer.examtests",
            deploymentTargets: .iOS("15.0"),
            sources: ["Features/Exam/Tests/**"],
            dependencies: [
                .target(name: "Exam"),
            ]
        ),
        .target(
            name: "Results",
            destinations: .iOS,
            product: .framework,
            bundleId: "com.ronaldoswift.interviewtrainer.results",
            deploymentTargets: .iOS("15.0"),
            sources: ["Features/Results/Sources/**/*.swift"],
            resources: ["Features/Results/Resources/**"],
            dependencies: [
                .target(name: "Ajustes"),
                .target(name: "Resumen"),
                .target(name: "Historial"),
            ]
        ),
        .target(
            name: "ResultsTests",
            destinations: .iOS,
            product: .unitTests,
            bundleId: "com.ronaldoswift.interviewtrainer.resultstests",
            deploymentTargets: .iOS("15.0"),
            sources: ["Features/Results/Tests/**"],
            dependencies: [
                .target(name: "Results"),
            ]
        ),
        .target(
            name: "Resumen",
            destinations: .iOS,
            product: .framework,
            bundleId: "com.ronaldoswift.interviewtrainer.resumen",
            deploymentTargets: .iOS("15.0"),
            sources: ["Features/Resumen/Sources/**/*.swift"],
            resources: ["Features/Resumen/Resources/**"],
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
            sources: ["Features/Historial/Sources/**/*.swift"],
            resources: ["Features/Historial/Resources/**"],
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
            sources: ["Features/RevisionRespuestas/Sources/**/*.swift"],
            resources: ["Features/RevisionRespuestas/Resources/**"],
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
