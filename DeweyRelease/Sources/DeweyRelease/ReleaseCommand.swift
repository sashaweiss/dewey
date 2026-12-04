import AllezKit
import ArgumentParser

private let project = Project(
    name: "dewey",
    versionSource: .xcodeProject(path: "dewey.xcodeproj", scheme: "dewey"),
    product: .xcodeApp(projectPath: "dewey.xcodeproj", scheme: "dewey")
)

@main
struct ReleaseCommand: AsyncParsableCommand {
    static let configuration = project.commandConfiguration

    @OptionGroup
    var options: ReleaseOptions

    func run() async throws {
        try await Release(project: project, options: options).run()
    }
}
