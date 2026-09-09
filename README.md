# oatp-proofwidgets

[![CI](https://github.com/jonaprieto/oatp-proofwidgets/actions/workflows/ci.yml/badge.svg)](https://github.com/jonaprieto/oatp-proofwidgets/actions/workflows/ci.yml)
[![Release](https://img.shields.io/github/v/release/jonaprieto/oatp-proofwidgets?display_name=tag&sort=semver)](https://github.com/jonaprieto/oatp-proofwidgets/releases)
[![Lean 4](https://img.shields.io/badge/Lean%204-v4.33.1-6f42c1)](lean-toolchain)
[![Docs](https://img.shields.io/badge/docs-GitHub%20Pages-4c8bf5)](https://jonaprieto.github.io/oatp-proofwidgets/)
[![License](https://img.shields.io/badge/license-Apache--2.0-green)](LICENSE)

Optional ProofWidgets4 views for [`oatp`](https://github.com/jonaprieto/oatp) goal snapshots and
proof-search events.

## Problem

Interactive OATP views are useful during proof search, but ProofWidgets should remain optional for
consumers that only need the core package.

## Development

This project is maintained by its author with AI-assisted development tools.
Changes are reviewed, tested, and remain the maintainer's responsibility.

## Install

```lean
require oatp-proofwidgets from git
  "https://github.com/jonaprieto/oatp-proofwidgets.git" @ "v0.1.3"
```

## Quick start

```lean
import OATPProofWidgets

open OATP

#html OATPProofWidgets.goalHtml {
  title := "demo theorem"
  context := #["h₁ : a ≤ b", "h₂ : b ≤ c"]
  target := "a ≤ c"
}
```

The renderer returns `ProofWidgets.Html`. It does not run provers or perform terminal IO.

## Build

```sh
lake build OATPProofWidgets OATPProofWidgets.Properties demo tests
lake exe demo
lake exe tests
```

## License

Apache-2.0.
