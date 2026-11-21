/-
Copyright (c) 2026 Jonathan Prieto-Cubides. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Jonathan Prieto-Cubides
-/

import OATP.Core
import OATP.Events
import ProofWidgets.Component.HtmlDisplay

/-!
# OATPProofWidgets: optional proof-search views

This package turns OATP's pure goal and search events into ProofWidgets4 HTML.
It depends on the core OATP package only; terminal rendering remains in the
TermColor ecosystem and this package does not perform network or prover IO.
-/

namespace OATPProofWidgets

open OATP
open _root_.Lean (Json)
open _root_.ProofWidgets (Html)

private
def elementWith
    (tag : String)
    (attributes : List (String × Json))
    (children : List Html)
    : Html
    :=
  .element tag attributes.toArray children.toArray

private
def element
    (tag : String)
    (children : List Html)
    : Html
    :=
  elementWith tag [] children

private def text (value : String) : Html := .text value

def goalText
    (snapshot : GoalSnapshot)
    : String
    :=
  let context := String.intercalate "\n" (snapshot.context.toList.map ("  " ++ ·))
  if context.isEmpty then
    s!"{snapshot.title}\n⊢ {snapshot.target}"
  else
    s!"{snapshot.title}\n{context}\n⊢ {snapshot.target}"

def goalHtml
    (snapshot : GoalSnapshot)
    : Html
    :=
  element "section" [
    element "h3" [text snapshot.title],
    elementWith "pre" [("className", .str "oatp-goal")] [text (goalText snapshot)]
  ]

def eventHtml
    : SearchEvent →
      Html
  | .goal snapshot => goalHtml snapshot
  | .attempt attempt =>
      element "p" [text s!"{attempt.tactic}: {attempt.outcome} ({attempt.elapsedMs} ms)"]
  | .note message => elementWith "p" [("className", .str "oatp-note")] [text message]
  | .result outcome =>
      elementWith "p" [("className", .str "oatp-result")] [text (outcome.status)]

end OATPProofWidgets
