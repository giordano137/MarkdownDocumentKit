# Changelog

The full notes for each version are in the
[GitHub releases](https://github.com/giordano137/MarkdownDocumentKit/releases).
Versions follow [SemVer](https://semver.org); before `1.0.0` a minor version may break the API.

## 0.5.1 (2026-12-08)

- Fixed: in PDF output a code block or callout is one box, no longer a tint behind each piece of text.
- Callout text is left-aligned instead of justified.
- Fixed: DOCX export shades code blocks and callouts, and sets code in Courier New.

## 0.5.0 (2026-09-24)

- Real, editable Word tables in DOCX export.
- Task lists and footnotes.
- **Breaking:** `.codeBlock` gained a `language` field.
- Minimum platforms lowered to iOS 16 and macOS 13.
- Fixed superscript footnote references in DOCX.

## 0.4.0 (2026-09-22)

- Mermaid diagrams through an injected `DiagramRenderer`, with a `DiagramPalette` from the theme.
- Fixed gaps between the lines of a code block.
- Fixed a possible crash in `DocumentTheme.calloutTint(for:)`.

## 0.3.0 (2026-09-22)

- `DocumentTheme` for colors, font sizes and spacing.

## 0.2.0 (2026-09-22)

- iOS (UIKit) support.

## 0.1.0 (2026-09-22)

- First tagged release: Markdown to PDF, DOCX or `NSAttributedString`.
