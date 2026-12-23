/-
  SPDX-FileCopyrightText: 2026 Solarity AI LLC <https://solarityai.com>
  SPDX-License-Identifier: LicenseRef-Solarity-AI-Use
-/
import DhammapadaLean.generated.Rules
/-!
  The rules of the monks in 3 schools, by the 8 classes that all 3 share. The counts of the classes come from
  the 3 translations named in data/SOURCES.md; Lean adds them up and compares them.
-/
namespace DhammapadaLean

/-- The 8 classes, in the order of the lists, from the heaviest to the lightest and then the ways to settle a dispute. -/
def classes : List (String × String) :=
  [("pārājika", "Expulsion"), ("saṅghādisesa", "Meeting of the community"), ("aniyata", "Undecided cases"), ("nissaggiya", "Giving up an item"),
   ("pācittiya", "Confession"), ("pāṭidesanīya", "Acknowledgment"), ("sekhiya", "Training"), ("adhikaraṇasamatha", "Settling disputes")]

def total (counts : List Nat) : Nat := counts.foldl (· + ·) 0

/-- **The 3 lists count 227, 250 and 258 rules.** -/
theorem rule_totals :
    ruleCounts.map (fun r => (r.1, total r.2)) = [("Theravada", 227), ("Dharmaguptaka", 250), ("Mulasarvastivada", 258)] ∧
    ruleCounts.all (fun r => r.2.length == classes.length) = true := by decide +kernel

/-- The number of rules in class `i`, for each school. -/
def inClass (i : Nat) : List Nat := ruleCounts.map (·.2.getD i 0)

/-- The classes where the 3 schools do not have the same number. -/
def differing : List Nat := (List.range classes.length).filter fun i => (inClass i).any (· != (inClass i).headD 0)

/-- **The number of rules differs in 2 of the 8 classes only**: confession (92, 90 and 90) and training (75, 100 and 108). -/
theorem two_classes_differ : differing = [4, 6] ∧ inClass 4 = [92, 90, 90] ∧ inClass 6 = [75, 100, 108] := by decide +kernel

/-- Without the training rules, the lists count 152, 150 and 150. -/
theorem without_training : ruleCounts.map (fun r => total (r.2.eraseIdx 6)) = [152, 150, 150] := by decide +kernel

end DhammapadaLean
