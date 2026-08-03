# oatp-proofwidgets

[![CI](https://github.com/jonaprieto/oatp-proofwidgets/actions/workflows/ci.yml/badge.svg)](https://github.com/jonaprieto/oatp-proofwidgets/actions/workflows/ci.yml)
[![Lean 4](https://img.shields.io/badge/Lean-v4.32.1-blue)](lean-toolchain)
[![License](https://img.shields.io/badge/license-Apache--2.0-green)](LICENSE)

Optional ProofWidgets4 views for [OATP](https://github.com/jonaprieto/oatp)
goal snapshots and proof-search events.

## Install

This package is optional: applications that only need OATP's pure model,
terminal output, or process/HTTP backends do not install it.

```lean
require "oatp-proofwidgets" from git
  "https://github.com/jonaprieto/oatp-proofwidgets.git"
  @ "v0.1.0"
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

The renderer is pure: it converts OATP data into `ProofWidgets.Html`. It does
not run a prover, contact SystemOnTPTP, or duplicate terminal rendering.

## Development

```sh
lake build OATPProofWidgets OATPProofWidgets.Properties demo tests
lake exe demo
lake exe tests
python3 scripts/style-check.py
python3 scripts/check-axioms.py
```

The optional package follows OATP's pinned dependency and separate-properties
conventions. CI runs all builds, tests, style checks, and the axiom audit on
every push and pull request.

## License

Apache-2.0.
