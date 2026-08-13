# oatp-proofwidgets

[![CI](https://github.com/jonaprieto/oatp-proofwidgets/actions/workflows/ci.yml/badge.svg)](https://github.com/jonaprieto/oatp-proofwidgets/actions/workflows/ci.yml)
[![Release](https://img.shields.io/github/v/release/jonaprieto/oatp-proofwidgets?display_name=tag&sort=semver)](https://github.com/jonaprieto/oatp-proofwidgets/releases)
[![Lean 4](https://img.shields.io/badge/Lean%204-v4.33.0-6f42c1)](lean-toolchain)
[![Docs](https://img.shields.io/badge/docs-GitHub%20Pages-4c8bf5)](https://jonaprieto.github.io/oatp-proofwidgets/)
[![License](https://img.shields.io/badge/license-Apache--2.0-green)](LICENSE)

Optional ProofWidgets4 views for [`oatp`](https://github.com/jonaprieto/oatp) goal snapshots and
proof-search events.

## Status and review

These libraries are actively evolving and are developed with AI assistance and human review.
CI and machine-checked proofs provide useful evidence, but do not guarantee correctness,
soundness, portability, performance, or suitability for every use case. Validate behavior
and assumptions before relying on a release.

Reviewer feedback is welcome, especially on correctness, proofs, API design, usability,
portability, performance, documentation, and real-world use. Please use the
[issue tracker](https://github.com/jonaprieto/oatp-proofwidgets/issues) or open a PR with a
reproducible example and the expected behavior.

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
