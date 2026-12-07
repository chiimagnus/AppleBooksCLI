import ArgumentParser
import Foundation

struct AppleBooksCLI: ParsableCommand {
    static let configuration = CommandConfiguration(
        commandName: "applebookscli",
        abstract: "Read and manage Apple Books data from the command line.",
        discussion: """
        Output: operations return JSON on stdout. Errors and diagnostics go to stderr.
        Use error.code, reason and recoveryHint rather than matching message text.
        Find exact stable identities by list/search before reading or writing. A numeric-looking
        stable ID is not a local primary key. Use returned opaque cursors unchanged with
        the same filters and order; export rather than scanning for complete artifacts.
        A truncatedFields entry means presentation text is incomplete.
        Help/version require no library access; inspect the relevant leaf help before use.
        For permission or capability failures, see doctor. EPUB content requires readable local files.
        """,
        version: Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String ?? "dev",
        subcommands: [
            DoctorCommand.self,
            BooksCommand.self,
            ReadingCommand.self,
            StatsCommand.self,
            ContentCommand.self,
            AnnotationsCommand.self,
            CollectionsCommand.self,
            SyncCommand.self,
            ExportCommand.self,
            BackupsCommand.self,
            HistoryCommand.self,
        ]
    )
}
