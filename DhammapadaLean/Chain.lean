/-
  SPDX-FileCopyrightText: 2026 Solarity AI LLC <https://solarityai.com>
  SPDX-License-Identifier: LicenseRef-Solarity-AI-Use
-/
import DhammapadaLean.Words
/-!
  The 12 links of dependent arising, read from the Pali of SN 12.1.

  The sutta gives 11 steps for how suffering arises ("with ignorance as condition, formations") and 11 for how it
  ends ("with the end of ignorance, the end of formations"). Lean checks that both lists are the same line of 12
  links, and what follows when every step holds. It does not check that the steps hold in life.
-/
namespace DhammapadaLean
open Scripture

/-- Words around the links: "monks", "but", and "with the complete fading away and end". -/
def around : List Word := ["bhikkhave", "tveva", "asesavirāganirodhā"].map pali

/-- What the sutta adds to the name of a link: "as condition", "with the end of", "the end of", "of", and the case ending ṁ. -/
def endings : List Word := ["paccayā", "nirodhā", "nirodho", "ya", "ṁ"].map pali

def dropEnding (w : Word) (e : Word) : Word :=
  if startsWith e.reverse w.reverse then (w.reverse.drop e.length).reverse else w

/-- The name of a link without its ending and its last vowel, which changes with the grammar. -/
def stem (w : Word) : Word := (endings.foldl dropEnding w).dropLast

/-- A step from 1 link to the next: the first 2 words of the line, as stems. -/
def step (line : Codes) : Word × Word :=
  match (words line).filter (!around.contains ·) with
  | a :: b :: _ => (stem a, stem b)
  | _ => ([], [])

/-- The links in the order the sutta names them. -/
def links : List Word := (arisingLines.map fun l => (step l).1) ++ ((arisingLines.map fun l => (step l).2).getLast?).toList

/-- The 12 names in letters, without their last vowel. -/
theorem links_named : links.map Codes.toText =
    ["avijj", "saṅkhār", "viññāṇ", "nāmarūp", "saḷāyatan", "phass", "vedan", "taṇh", "upādān", "bhav", "jāt", "jarāmaraṇ"] := by
  decide +kernel

/-- **The chain runs through the same 12 links in both lists**: 12 different links, each step goes from a link to the
    next one, and the 11 steps of the ending are the 11 steps of the arising. -/
theorem same_chain :
    links.length = 12 ∧ links.Nodup ∧
    arisingLines.map step = links.zip links.tail ∧ ceasingLines.map step = links.zip links.tail := by decide +kernel

/-- In a line where each neighbour holds exactly when the other does, all hold or none does. -/
theorem all_or_none {α : Type} (P : α → Prop) : ∀ (l : List α), (∀ p ∈ l.zip l.tail, P p.1 ↔ P p.2) →
    ∀ x ∈ l, ∀ y ∈ l, P x ↔ P y
  | [], _, x, hx, _, _ => by cases hx
  | [a], _, x, hx, y, hy => by simp at hx hy; rw [hx, hy]
  | a :: b :: rest, h, x, hx, y, hy => by
    have ab : P a ↔ P b := h (a, b) (by simp)
    have ih := all_or_none P (b :: rest) (fun p hp => h p (by simp at hp ⊢; exact Or.inr hp))
    have to_b : ∀ z ∈ a :: b :: rest, P z ↔ P b := by
      intro z hz
      cases List.mem_cons.mp hz with
      | inl e => rw [e]; exact ab
      | inr m => exact ih z m b (by simp)
    exact (to_b x hx).trans (to_b y hy).symm

/-- **The 12 links stand or fall together.** Read each step of the arising as "when the 1st is there, the 2nd is there",
    and each step of the ending as "when the 1st is not there, the 2nd is not there". Then the 12 links are there
    together or not at all: when any 1 of them is not there, none is. It says nothing about before and after. -/
theorem stand_or_fall (There : Word → Prop)
    (arises : ∀ s ∈ arisingLines.map step, There s.1 → There s.2)
    (ends : ∀ s ∈ ceasingLines.map step, ¬There s.1 → ¬There s.2) :
    ∀ x ∈ links, ∀ y ∈ links, There x ↔ There y := by
  apply all_or_none
  intro p hp
  refine ⟨arises p (same_chain.2.2.1 ▸ hp), fun h => ?_⟩
  exact Classical.byContradiction fun n => ends p (same_chain.2.2.2 ▸ hp) n h

/-- The arising steps alone do not say this: suffering could be there without ignorance. -/
theorem arising_alone_is_weaker : ∃ There : Word → Prop,
    (∀ s ∈ arisingLines.map step, There s.1 → There s.2) ∧ ¬∀ x ∈ links, ∀ y ∈ links, There x ↔ There y := by
  refine ⟨fun w => w ≠ stem (pali "avijjā"), ?_, ?_⟩
  · rw [same_chain.2.2.1]; decide +kernel
  · intro h
    have := (h (links.getD 0 []) (by decide +kernel) (links.getD 1 []) (by decide +kernel)).mpr (by decide +kernel)
    exact absurd this (by decide +kernel)

/-- The links in English. -/
def english : List String :=
  ["ignorance", "formations", "consciousness", "name and form", "the 6 sense bases", "contact", "feeling", "craving", "clinging",
   "becoming", "birth", "old age and death"]

theorem english_length : english.length = links.length := by decide +kernel

/-- The links in Pali, with their last vowel. -/
def paliNames : List String :=
  ["avijjā", "saṅkhārā", "viññāṇa", "nāmarūpa", "saḷāyatana", "phassa", "vedanā", "taṇhā", "upādāna", "bhava", "jāti", "jarāmaraṇa"]

theorem paliNames_are_links : paliNames.map (fun n => stem (pali n)) = links := by decide +kernel

end DhammapadaLean
