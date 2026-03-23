import ArgumentParser
import Foundation
import RegexBuilder

enum Separator: String, ExpressibleByArgument, CaseIterable {
    case hyphen = "-"
    case underscore = "_"

    var character: Character { Character(rawValue) }
}

@main
struct Slugify: ParsableCommand {
    static let configuration = CommandConfiguration(
        commandName: "slugify",
        abstract: "Converts a string into a URL-friendly slug.",
        discussion: """
            Examples:
              slugify "Hello World"               → hello-world
              slugify -s _ "Olá, como vai você?"  → ola_como_vai_voce
              slugify "  Título -- Especial  "    → titulo-especial
            """
    )

    @Argument(help: "The string to slugify.")
    var input: [String]

    @Option(name: [.short, .long], help: "Separator character: '-' (default) or '_'.")
    var separator: Separator = .hyphen

    @Flag(name: [.short, .long], help: "Preserve original casing instead of lowercasing.")
    var preserveCase = false

    mutating func run() throws {
        let text = input.joined(separator: " ")
        guard !text.trimmingCharacters(in: .whitespaces).isEmpty else {
            throw ValidationError("Input must not be empty or whitespace-only.")
        }
        print(slugify(text, separator: separator.character, preserveCase: preserveCase))
    }
}

func slugify(_ input: String, separator: Character, preserveCase: Bool = false) -> String {
    let sep = String(separator)

    // 1. Transliterate to Latin and strip diacritics in one pass
    let latinized =
        input
        .applyingTransform(.toLatin, reverse: false)?
        .applyingTransform(.stripDiacritics, reverse: false)
        ?? input

    // 2. Optionally lowercase
    let cased = preserveCase ? latinized : latinized.lowercased()

    // 3. Replace non-alphanumeric characters with the separator
    let replaced = cased.unicodeScalars.map { scalar in
        CharacterSet.alphanumerics.contains(scalar) ? String(scalar) : sep
    }.joined()

    // 4. Collapse consecutive separators using regex (requires iOS 16+ / macOS 13+)
    let collapsed: String
    if #available(macOS 13, iOS 16, *) {
        collapsed = replaced.replacing(Regex { Capture { OneOrMore(sep) } }) { _ in sep }
    } else {
        // Fallback: iterative replacement for older OS versions
        var temp = replaced
        while temp.contains(sep + sep) {
            temp = temp.replacingOccurrences(of: sep + sep, with: sep)
        }
        collapsed = temp
    }

    // 5. Trim leading/trailing separators
    return collapsed.trimmingCharacters(in: CharacterSet(charactersIn: sep))
}
