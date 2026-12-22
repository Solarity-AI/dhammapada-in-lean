/-
  SPDX-FileCopyrightText: 2026 Solarity AI LLC <https://solarityai.com>
  SPDX-License-Identifier: LicenseRef-Solarity-AI-Use
-/
import DhammapadaLean.generated.Passages
/-! Reading Pali words from the letters of the pinned text. -/
namespace DhammapadaLean
open Scripture

/-- A word, each letter as its Unicode number. -/
abbrev Word := List Nat

/-- A letter of the Pali alphabet in Latin script: a to z, or a letter with a mark. Commas, dashes and quotes are not letters. -/
def isLetter (c : Nat) : Bool := (Nat.ble 97 c && Nat.ble c 122) || (Nat.ble 224 c && Nat.ble c 7935)

/-- A capital A to Z as a small letter. (No line read here starts with a marked capital.) -/
def small (c : Nat) : Nat := if Nat.ble 65 c && Nat.ble c 90 then c + 32 else c

/-- 1 letter in front of the words already read; anything that is not a letter starts a new word. -/
def addLetter (c : Nat) : List Word → List Word
  | [] => [[small c]]
  | w :: ws => if isLetter (small c) then (small c :: w) :: ws else [] :: w :: ws

/-- The words of a line, in small letters. -/
def words (line : Codes) : List Word := (line.foldr addLetter [[]]).filter (!·.isEmpty)

/-- A Pali word as letters. Only used for the short word lists of these files. -/
def pali (s : String) : Word := s.toList.map Char.toNat

/-- `p` stands at the start of the word. -/
def startsWith : Word → Word → Bool
  | [], _ => true
  | _, [] => false
  | p :: ps, w :: ws => Nat.beq p w && startsWith ps ws

/-- `p` stands somewhere in the word. -/
def within (p : Word) : Word → Bool
  | [] => p.isEmpty
  | w :: ws => startsWith p (w :: ws) || within p ws

end DhammapadaLean
