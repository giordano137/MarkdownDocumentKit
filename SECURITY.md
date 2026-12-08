# Security

## Report a problem

Please do **not** open a public issue. Use GitHub's private reporting: the *Security* tab of this
repository, *Report a vulnerability*.

Say what you did, what happened, what you expected, and which version or commit you used. A Markdown
file that reproduces the problem helps most.

This is a project without a company behind it. You get an answer as soon as possible, but no promise
about time.

## Versions

Until `1.0.0` only the latest release and `main` get fixes.

## What matters most

The package reads Markdown that may come from an untrusted source:

- a crash, hang or runaway memory use caused by a document
- reading local files or reaching the network without an injected renderer doing it
- document content that breaks out of its place in the generated DOCX or PDF
