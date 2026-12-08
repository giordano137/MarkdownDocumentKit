#if canImport(AppKit)
import AppKit
import Testing
@testable import MarkdownDocumentKit

private func documentXML(for markdown: String) throws -> String {
    let data = try WordDocumentExporter.export(DocumentParser.parse(markdown), title: "T")
    let entry = try #require(try MinimalZipArchive.read(data).first { $0.name == "word/document.xml" })
    return try #require(String(data: entry.uncompressedData, encoding: .utf8))
}

/// The `<w:p>` elements of the document body, in order.
private func paragraphs(of xml: String) -> [String] {
    xml.components(separatedBy: "<w:p>").dropFirst().map { String($0.prefix(upTo: $0.range(of: "</w:p>")!.lowerBound)) }
}

@Test func calloutLabelAndBodyAreShadedParagraphsInDOCX() throws {
    let all = paragraphs(of: try documentXML(for: "Before.\n\n> [!NOTE]\n> Body.\n\nAfter."))
    let shaded = all.filter { $0.contains("<w:shd ") }
    #expect(shaded.count == 2)
    #expect(shaded.first?.contains(">Note<") == true)
    #expect(shaded.last?.contains(">Body.<") == true)
}

@Test func everyCodeLineIsShadedIncludingAnEmptyOne() throws {
    let xml = try documentXML(for: "```\na\n\nb\n```")
    #expect(paragraphs(of: xml).filter { $0.contains("<w:shd ") }.count == 3)
}

@Test func shadingLeavesNoMarkerTextBehind() throws {
    let xml = try documentXML(for: "> [!TIP]\n> Body.\n\n```\ncode\n```")
    #expect(!xml.unicodeScalars.contains { (0xE000...0xF8FF).contains($0.value) })
}
// The system's monospaced font has a private name that no other program can resolve; readers fall
// back to a serif font.
@Test func codeInDOCXUsesAMonospacedFontOtherProgramsKnow() throws {
    let xml = try documentXML(for: "```\ncode\n```")
    #expect(!xml.contains(".AppleSystemUIFontMonospaced"))
    #expect(xml.contains("w:ascii=\"Courier New\""))
}
#endif
