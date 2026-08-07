# oatp-proofwidgets

[![CI](https://github.com/jonaprieto/oatp-proofwidgets/actions/workflows/ci.yml/badge.svg)](https://github.com/jonaprieto/oatp-proofwidgets/actions/workflows/ci.yml)
[![Lean 4](https://img.shields.io/badge/Lean%204-library-5f5f5f)](lean-toolchain)
[![License](https://img.shields.io/badge/license-Apache--2.0-green)](LICENSE)

Optional ProofWidgets4 views for [`oatp`](https://github.com/jonaprieto/oatp) goal snapshots and
proof-search events.

Version: `v0.1.1`

## Install

```lean
require oatp-proofwidgets from git
  "https://github.com/jonaprieto/oatp-proofwidgets.git" @ "v0.1.1"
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
