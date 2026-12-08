# Contributing

PRs welcome. For anything bigger than a bugfix — a new block type, a
change to the public API, a new injection point — open an issue first and
say what you're after. That isn't a gate, it's so you don't spend two
evenings on something that turns out to be out of scope or already
half-solved elsewhere in the package.

- **`swift test` must be green** before you open a PR.
- **New behavior needs new tests** — not just the happy path, the edge
  cases too (an empty/zero-column table, a missing renderer, a ragged
  table row, that kind of thing). A PR that changes behavior with no test
  covering it is the one case "tests pass" is trivially true and means
  nothing.
- **Cross-platform code needs both platforms.** If you touch
  `DocumentRenderer`/`TableRenderer`/`PDFRenderer`, run the macOS tests
  *and* the Simulator ones:

  ```
  swift test
  xcrun simctl list devices available     # pick any installed iPhone
  xcodebuild test -scheme MarkdownDocumentKit \
    -destination "platform=iOS Simulator,name=iPhone 17"
  ```

  Substitute whatever `simctl` lists — the device names Xcode ships with
  change every year, so a pinned one rots. Two things worth knowing:
  `xcodebuild` reacts to an unknown destination by printing its list of
  known ones and carrying on, which reads like output rather than like a
  failure, so confirm you actually got `** TEST SUCCEEDED **`. And the
  Simulator run has fewer tests than `swift test` — the DOCX ones are
  `canImport(AppKit)`-gated and don't exist there.

  This package runs on both platforms from one shared implementation, and
  a coordinate-space or font-availability bug can pass on one and silently
  break the other (see [ARCHITECTURE.md](ARCHITECTURE.md) for real
  examples of exactly that). CI runs both jobs too, but catching it
  locally is faster than catching it in review.
- **Visual changes want a real look.** For spacing, colors or pagination,
  open the generated PDF rather than only asserting on attributes — see
  "Green is not the same as right" below for why that catches what tests
  don't. Checking with something that is not this codebase (`unzip`,
  `python-docx`, an actual reader) beats our own writer being validated
  against our own reader.
- **Keep the zero-dependency policy:** no new Swift package dependencies.
  Math typesetting, image I/O, and diagram rendering are injected via
  `FormulaRenderer`/`ImageRenderer`/`DiagramRenderer` on purpose — see the
  README's "Injecting math, images, and diagrams" section before adding a
  new capability that needs I/O or a third-party library.

## Commits

[Conventional Commits](https://www.conventionalcommits.org/en/v1.0.0/):
`<type>(<scope>): <summary>`.

- Types: `feat`, `fix`, `docs`, `test`, `refactor`, `perf`, `build`, `ci`,
  `chore`, `revert`. A breaking change gets `!` before the colon.
- The scope is optional: `parser`, `renderer`, `pdf`, `docx`.
- The summary is imperative, starts in lower case, has no full stop and the
  whole first line is at most 72 characters (aim for 50).
- The body, after a blank line, says why. One change per commit, a fix together
  with its regression test.
- No `Co-Authored-By` or "generated with" lines.

Run `sh scripts/setup-git.sh` once per clone to enable the hooks. The
`pre-push` hook guards the maintainer's identity: with your own commits, push
with `STANDARDS_ALLOW_FOREIGN=1 git push`.

## Workflow

- Work on a short-lived branch named `<type>/<short-description>` and open a pull
  request. Nothing is committed to `main` directly.
- Pull requests are merged by rebase or squash, without merge commits. The title
  follows the commit format.
- `main` always builds and passes the tests, and is never rewritten.

## Working with AI

Using AI to help write a pull request, including the actual code, is fine here. Plenty of this codebase was built exactly that way, see [ARCHITECTURE.md](ARCHITECTURE.md) for the honest history, real bugs included. No disclosure is required, there is no "explain every line" gate, and nobody gets a hard time for using the tools they have.

So this is not a warning. It is what is actually looked at in a review, written down so you know it before you spend the effort.

- **You are the director, the AI is the worker.** It executes, the design is yours. A model has no need of its own, and architecture is the answer to a problem somebody actually *has*: "I needed this, it was missing, so it had to look like this". That problem is yours. A model can build a shape, but it cannot tell you why that shape is right for a requirement it never had. So the question about a pull request is never "did you type this yourself", it is "what does this make possible, and why in this form".
- **Syntax is not the bar, the decision is.** You do not need to produce Swift from memory to contribute here. You do need to know what *capability* changed, not the diff line by line: does a new field source-break existing exhaustive switches where a new case would not have, does a new capability belong behind an injection point instead of being built in, does it touch the public shape of the core types. If it changes the public API, be ready to say why this way and not another.
- **Green is not the same as right.** A test that passes with and without your fix has tested nothing: put the bug back, see the test go red, fix it again, see it go green. Nobody expects a perfect test, but cover the case you wrote the fix for. Where the output is a file, open the file: several real bugs here passed every test and were only visible in the generated PDF or DOCX. An AI will happily write "works as expected" about code it never ran.

Letting a second model review the diff is a decent way to catch a missed edge case, and worth doing. It cannot answer the question of *fit*, though: it has the same blind spot as the first one, no stake in the project and no idea what it is for. That part stays with you.

If a contribution does not fit as it is, that is a conversation, not a wall. Say what you were after, you will hear what does not fit and why, and there is often another way to help or a version that does fit.

## Releasing

Bump `MarkdownDocumentKit.version` in `MarkdownDocumentKit.swift` and add the
release to [CHANGELOG.md](CHANGELOG.md) in a pull request. Merge it **before**
tagging, then tag the merged commit:

```
git switch main
git pull --ff-only

git tag -a vX.Y.Z -m "vX.Y.Z — one-line summary

Longer description: what changed, why, how it was verified."
git push origin vX.Y.Z
```

Pushing the `vX.Y.Z` tag is what triggers everything else — `release.yml`
picks it up and creates the matching GitHub Release automatically, using
the tag's own annotation as the release notes. Don't run
`gh release create` by hand; if the tag's message is wrong, fix the tag
and re-push rather than editing the release separately, so the two never
drift apart.

Follows [SemVer](https://semver.org); see the README's "Versioning"
section for what that means pre-1.0.
