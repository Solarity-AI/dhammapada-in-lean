/-
  SPDX-FileCopyrightText: 2026 Solarity AI LLC <https://solarityai.com>
  SPDX-License-Identifier: LicenseRef-Solarity-AI-Use
-/
import DhammapadaLean.Words
import DhammapadaLean.generated.Texts
/-!
  The Dhammapada ends with verses that count its own verses: "In the Pairs 20 stanzas, in Heedfulness 12 ...".
  Lean reads the number words from the letters and compares them with the verses of the pinned text.
-/
namespace DhammapadaLean
open Scripture

/-- The number words of the closing verses. A longer word stands before the shorter one inside it. -/
def numberWords : List (Word × Nat) :=
  [("ekatālīsa", 41), ("ekavīsati", 21), ("chabbīsa", 26), ("catuddasa", 14), ("sattarasa", 17), ("cuddasa", 14), ("ekādasa", 11),
   ("dvādasa", 12), ("ṭhārasa", 18), ("cattāri", 4), ("terasa", 13), ("soḷasa", 16), ("vīsati", 20), ("tevīsa", 23), ("satta", 7),
   ("dasa", 10)].map fun p => (pali p.1, p.2)

/-- The 26 chapters by the start of their names, in the order of the book. -/
def chapterStems : List Word :=
  ["yamak", "appamād", "citta", "puppha", "bāl", "paṇḍita", "arahant", "sahass", "pāpa", "daṇḍa", "jarā", "atta", "loka", "buddha",
   "sukh", "piya", "kodha", "mala", "dhammaṭṭh", "magga", "pakiṇṇ", "niray", "nāg", "taṇhā", "bhikkhu", "brāhmaṇ"].map pali

/-- The number a word holds, 0 when it holds none. -/
def numberIn (w : Word) : Nat := ((numberWords.find? fun p => within p.1 w).map (·.2)).getD 0

/-- The number of a line: "dasa satta" is 10 and 7, so 17. -/
def lineNumber (line : Codes) : Nat := (words line).foldl (fun n w => n + numberIn w) 0

/-- The chapters a line names, by their places from 0. -/
def lineChapters (line : Codes) : List Nat :=
  (words line).filterMap fun w => chapterStems.findIdx? fun s => startsWith s w

/-- Go through the lines and give each number to the chapters named with it. A line that names chapters only, or a
    number only, is read together with the next line. -/
def readCounts : List Codes → List Nat → Nat → List (Nat × Nat)
  | [], _, _ => []
  | l :: ls, chapters, number =>
    let cs := chapters ++ lineChapters l
    let n := number + lineNumber l
    if cs.isEmpty || Nat.beq n 0 then readCounts ls cs n else cs.map (·, n) ++ readCounts ls [] 0

/-- What the closing verses say: (place of the chapter from 0, number of verses). -/
def saidCounts : List (Nat × Nat) := readCounts countingLines [] 0

/-- The verses of each chapter in the pinned Pali text. -/
def foundCounts : List Nat := (textPaliCodes.headD []).map (·.2.length)

/-- **The book counts its own verses rightly** in the pinned edition: its closing verses name the 26 chapters in order, and each number is
    the number of verses the chapter has. -/
theorem own_count : saidCounts = (List.range 26).zip foundCounts ∧ foundCounts.length = 26 := by decide +kernel

/-- "4 hundreds of stanzas, and 23 more": the total the closing verses give is the total of the text. -/
theorem book_total : (totalLines.map lineNumber) = [4, 23] ∧ foundCounts.foldl (· + ·) 0 = 4 * 100 + 23 := by decide +kernel

/-- "that one I call a brahmin", the last line of many verses of chapter 26. -/
def refrain : List Word := ["tamahaṁ", "brūmi", "brāhmaṇaṁ"].map pali

/-- The verses of the last chapter that end with the refrain. -/
def withRefrain : List Nat :=
  (((textPaliCodes.headD []).getD 25 (0, [])).2.zipIdx 383).filterMap fun p =>
    if ((words p.1).reverse.take 3).reverse == refrain then some p.2 else none

/-- The refrain ends 32 of the 41 verses of the last chapter: 385, 386, 391 and all from 395 to 423. -/
theorem refrain_verses : withRefrain = [385, 386, 391] ++ List.range' 395 29 := by decide +kernel

end DhammapadaLean
