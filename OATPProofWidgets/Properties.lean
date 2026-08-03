/-
Copyright (c) 2026 Jonathan Prieto-Cubides. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Jonathan Prieto-Cubides
-/

import OATPProofWidgets

namespace OATPProofWidgets.Properties

theorem goal_text_render :
    goalText {
      title := "demo"
      context := #["h : p"]
      target := "p"
    } = "demo\n  h : p\n⊢ p" := by
  rfl

#print axioms goal_text_render

end OATPProofWidgets.Properties
