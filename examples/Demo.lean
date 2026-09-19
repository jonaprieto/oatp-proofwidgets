/-
Copyright (c) 2026 Jonathan Prieto-Cubides. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Jonathan Prieto-Cubides
-/

import OATPProofWidgets

open OATP

#html OATPProofWidgets.goalHtml {
  title := "demo theorem"
  context := #["h₁ : a ≤ b", "h₂ : b ≤ c"]
  target := "a ≤ c"
}

def main
    : IO UInt32
    := do
  IO.println "OATP ProofWidgets demo compiled; open this file in the Lean infoview."
  return 0
