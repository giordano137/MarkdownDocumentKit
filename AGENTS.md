# MarkdownDocumentKit

A Swift package that turns finished Markdown into a finished document: PDF, DOCX or
an `NSAttributedString`. iOS 16+ and macOS 13+.

## Build and test

```
swift build --build-tests
swift test
```

Changes to rendering code also need the iOS Simulator run, see
[CONTRIBUTING.md](CONTRIBUTING.md). DOCX export exists only with AppKit.

## Decisions not to reverse casually

- No package dependencies. Math, image loading and diagrams are injected through
  `FormulaRenderer`, `ImageRenderer` and `DiagramRenderer`.
- No live editing and no incremental or streaming parsing. That belongs to the app
  that uses the package.
- Markdown support is a bounded subset, not full CommonMark.
- `DocumentBlock` is a platform-independent data model without font or
  attributed-string types.
- DOCX tables are written as OOXML by this package, because AppKit's writer drops
  `NSTextTable` structure.

The history and reasoning are in [ARCHITECTURE.md](ARCHITECTURE.md).

## Conventions

Commit messages and the branch workflow are described in
[CONTRIBUTING.md](CONTRIBUTING.md). Run `sh scripts/setup-git.sh` once per clone.
