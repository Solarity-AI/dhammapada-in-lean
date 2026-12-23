/-
  SPDX-FileCopyrightText: 2026 Solarity AI LLC <https://solarityai.com>
  SPDX-License-Identifier: LicenseRef-Solarity-AI-Use
-/
import DhammapadaLean.generated.Topics
import DhammapadaLean.Chain
import DhammapadaLean.Counts
import DhammapadaLean.Rules
import DhammapadaLean.Sets
/-! Everything the site shows. The numbers in the tables are computed by the code the theorems are about. -/
namespace DhammapadaLean
open Scripture

def chapterNames : List String :=
  ["Pairs", "Heedfulness", "The mind", "Flowers", "Fools", "The wise", "The arahants", "Thousands", "Evil", "The rod", "Old age", "The self",
   "The world", "The Buddha", "Happiness", "What is dear", "Anger", "Stains", "The just", "The path", "Miscellaneous", "Hell",
   "The elephant", "Craving", "The monk", "The brahmin"]

theorem chapterNames_length : chapterNames.length = chapterStems.length := by decide +kernel

def countTable : Table where
  id := "counts"
  title := "The book counts its own verses"
  note := "The closing verses of the Dhammapada say how many verses each chapter has. Lean reads the Pali number words and counts the verses of the pinned edition. Not every edition has the same numbers; see what is not proven."
  columns := ["Chapter", "Name", "Verses, as the closing verses say", "Verses in the text"]
  rows := (List.range 26).map fun i =>
    [toString (i + 1), chapterNames.getD i "", toString (saidCounts.getD i (0, 0)).2, toString (foundCounts.getD i 0)]

def setTable : Table where
  id := "seven-sets"
  title := "The 7 sets of DN 16, together 37"
  note := "Later books call them the 37 aids to awakening. Lean reads each number from the Pali sentence. Some qualities, such as energy, stand in more than 1 set, so 37 counts places, not different qualities."
  columns := ["Set", "Pali", "Number"]
  rows := (setNames.zip setSizes).map fun (n, k) => [n.2, n.1, toString k]

def chainTable : Table where
  id := "chain"
  title := "The chain of 12 links"
  note := "SN 12.1 goes through the links twice: how suffering arises, and how it ends. Both lists are the same 11 steps. Read each step as \"when the 1st is there, the 2nd is there\", and in the ending as \"when the 1st is not there, the 2nd is not there\": then the 12 links are there together or not at all."
  columns := ["Link", "Pali", "English", "Arises from", "Ends with the end of"]
  rows := (List.range 12).map fun i =>
    let before (lines : List Codes) := match (lines.map step).find? (fun s => s.2 == links.getD i []) with
      | some s => english.getD (links.idxOf s.1) ""
      | none => "nothing named"
    [toString (i + 1), paliNames.getD i "", english.getD i "", before arisingLines, before ceasingLines]

def ruleTable : Table where
  id := "rules"
  title := "The monks' rules in 3 schools"
  note := "The numbers of the 8 classes are typed in from the 3 translations named in the sources. Lean adds them up and compares them; it does not compare the rules themselves. Other counts give other totals; see what is not proven."
  columns := ["Class", "Pali"] ++ ruleCounts.map (·.1)
  rows := (List.range 8).map (fun i => let c := classes.getD i ("", ""); [c.2, c.1] ++ (inClass i).map toString)
    ++ [["All rules", "pātimokkha"] ++ ruleCounts.map fun r => toString (total r.2)]

def repo : Repo := { canon, texts, schools, topics, tables := [countTable, setTable, chainTable, ruleTable] }

end DhammapadaLean
