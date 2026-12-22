/-
  SPDX-FileCopyrightText: 2026 Solarity AI LLC <https://solarityai.com>
  SPDX-License-Identifier: LicenseRef-Solarity-AI-Use
-/
import DhammapadaLean.Words
/-!
  The 7 sets of teachings that the Buddha names before his death in DN 16, later called the 37 aids to awakening.
  Lean reads the number of each set from the Pali sentence and adds them up.
-/
namespace DhammapadaLean
open Scripture

/-- The number words of the sentence, by how they start: 4, 5, 7 and 8. -/
def setNumbers : List (Word × Nat) := [("cattār", 4), ("pañc", 5), ("satta", 7), ("aṭṭh", 8)].map fun p => (pali p.1, p.2)

/-- The numbers of the sentence, in order. -/
def setSizes : List Nat :=
  (sevenSetsLine.flatMap words).filterMap fun w => (setNumbers.find? fun p => startsWith p.1 w).map (·.2)

/-- **The 7 sets add up to 37**: 4 + 4 + 4 + 5 + 5 + 7 + 8. -/
theorem seven_sets : setSizes = [4, 4, 4, 5, 5, 7, 8] ∧ setSizes.foldl (· + ·) 0 = 37 := by decide +kernel

/-- The sets as the sentence names them, and in English. -/
def setNames : List (String × String) :=
  [("satipaṭṭhānā", "Foundations of mindfulness"), ("sammappadhānā", "Right efforts"), ("iddhipādā", "Bases of power"),
   ("indriyāni", "Faculties"), ("balāni", "Powers"), ("bojjhaṅgā", "Factors of awakening"), ("aṭṭhaṅgiko maggo", "The noble eightfold path")]

/-- Every Pali name of the table stands in the sentence. -/
theorem names_in_sentence : setNames.all (fun n => (words (pali n.1)).all fun w => (sevenSetsLine.flatMap words).any (within w)) = true ∧
    setNames.length = setSizes.length := by decide +kernel

end DhammapadaLean
