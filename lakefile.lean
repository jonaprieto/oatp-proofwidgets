import Lake
open Lake DSL

package «oatp-proofwidgets» where
  version := v!"0.1.10"
  leanOptions := #[⟨`autoImplicit, false⟩, ⟨`relaxedAutoImplicit, false⟩]

require oatp from git
  "https://github.com/jonaprieto/oatp.git"
  @ "v0.7.12"

require "leanprover-community" / "proofwidgets" @ git "v0.0.108"

@[default_target]
lean_lib «OATPProofWidgets» where
  roots := #[`OATPProofWidgets]

lean_lib «OATPProofWidgets.Properties» where
  roots := #[`OATPProofWidgets.Properties]

lean_exe «demo» where
  root := `Demo
  srcDir := "examples"

lean_exe «tests» where
  root := `Tests
  srcDir := "test"
