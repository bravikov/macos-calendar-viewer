// swift-tools-version: 5.7
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "calendar-viewer",
    platforms: [
        .macOS(.v13) // macOS Ventura or later (for requestFullAccessToEvents)
    ],
    targets: [
        .executableTarget(
            name: "calendar-viewer",
            dependencies: [],
            linkerSettings: [
                .linkedFramework("EventKit")
            ]
        )
    ]
)
