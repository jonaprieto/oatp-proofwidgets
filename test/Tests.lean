/-
Copyright (c) 2026 Jonathan Prieto-Cubides. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Jonathan Prieto-Cubides
-/

import OATPProofWidgets

open OATP

def main
    : IO UInt32
    := do
  let rendered := OATPProofWidgets.goalText {
    title := "demo"
    context := #["h : p"]
    target := "p"
  }
  if rendered != "demo\n  h : p\n⊢ p" then
    throw <| IO.userError "ProofWidgets goal text changed"
  IO.println "OATP ProofWidgets tests passed"
  return 0
