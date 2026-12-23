<p align="center"><a href="https://solarityai.com"><img src="docs/assets/solarity-ai-logo.png" alt="Solarity AI" height="44"></a></p>

# Dhammapada in Lean

**Live demo:** https://solarity-ai.github.io/dhammapada-in-lean/

The 423 verses of the Dhammapada in Pali and in English, pinned unchanged, with facts that Lean 4 (a proof language in which a machine checks every step) proves about the book's own verse counts, the 37 aids to awakening, the 12-link chain and the monks' rules. Beside them, 48 cited readings from Theravada, Dharmaguptaka, Sarvastivada and Mulasarvastivada sources on 7 topics.

> ⚠ **Draft, not yet checked by scholars.** Readings are paraphrases of their sources, shown with no verdict.

## Start

```sh
git clone https://github.com/Solarity-AI/dhammapada-in-lean && cd dhammapada-in-lean && bash start.sh
```

It builds the proofs and runs every check. `bash start.sh --serve` also shows the site at http://localhost:8000. You need git, Python 3.9 or newer, and Lean ([elan](https://github.com/leanprover/elan); `start.sh` prints the install line when it is missing).

## The 4 headline proofs

1. **The book counts itself.** The closing verses of the Dhammapada say how many verses each of its 26 chapters has. Lean reads the Pali number words of the pinned edition and finds the same number in every chapter, 423 together. Not every edition has the same numbers. [Counts.lean](DhammapadaLean/Counts.lean)

2. **37 aids to awakening.** The 7 sets of teachings named in DN 16 add up: 4 + 4 + 4 + 5 + 5 + 7 + 8 = 37. [Sets.lean](DhammapadaLean/Sets.lean)

3. **The 12-link chain.** SN 12.1 tells how suffering arises and how it ends. Both lists run through the same 12 links. Read each step as "when the 1st is there, the 2nd is there", and in the ending as "when the 1st is not there, the 2nd is not there": then the 12 links are there together or not at all. [Chain.lean](DhammapadaLean/Chain.lean)

4. **The monks' rules.** Counted from 3 published translations, the lists of 3 schools have 227, 250 and 258 rules. The number of rules differs in 2 of the 8 classes only. [Rules.lean](DhammapadaLean/Rules.lean)

## What is proven, and what is not

<!-- claims:start -->
| Claim | Theorem | File | State |
| --- | --- | --- | --- |
| In the pinned Mahasangiti edition the Dhammapada counts its own verses rightly: its closing verses name the 26 chapters in order, and each number they give is the number of verses the chapter has | `own_count` | [DhammapadaLean/Counts.lean](DhammapadaLean/Counts.lean) | proven |
| The 7 sets of teachings in DN 16 add up to 37: 4 + 4 + 4 + 5 + 5 + 7 + 8, each number read from the Pali sentence | `seven_sets` | [DhammapadaLean/Sets.lean](DhammapadaLean/Sets.lean) | proven |
| Read each step of SN 12.1 as "when the 1st is there, the 2nd is there", and in the ending as "when the 1st is not there, the 2nd is not there": then the 12 links are there together or not at all | `stand_or_fall` | [DhammapadaLean/Chain.lean](DhammapadaLean/Chain.lean) | proven |
| The numbers of rules in the 8 classes, typed in from 3 published translations, add up to 227, 250 and 258 for the monks of 3 schools | `rule_totals` | [DhammapadaLean/Rules.lean](DhammapadaLean/Rules.lean) | proven |

| Claim | Why | State |
| --- | --- | --- |
| Which school reads the text rightly | Readings are shown side by side, with no verdict | not proven |
| That every edition counts its verses the same way | The proof is about the pinned edition; the Thai edition gives other numbers for 6 of the 26 chapters, and the Pali Text Society edition leaves these closing verses out | not proven |
| That the 12 links cause each other in life | Lean checks the 2 lists and what follows from their steps, not the steps themselves | not proven |
| That "with X as condition, Y" means "whenever X is there, Y is there" | It is 1 way to read the sutta, and the schools discuss it; the theorem names it as its assumption | not proven |
| That the 12 links come or end at the same moment | The theorem has no before and after; how the links lie in time is a question the schools discuss | not proven |
| That each school has 1 fixed number of rules | Published counts differ: the Mulasarvastivada edition we counted numbers 108 training rules, but the closing words of the text say 112; other sources give 253 for that list (a total only) and 220 for the Theravada list (without the 7 ways to settle disputes) | not proven |
| That the 3 schools have the same rules in the other 6 classes | Lean compares how many rules a class has, not what the rules say | not proven |
| That the 37 are 37 different qualities | Some stand in more than 1 set, such as energy and mindfulness; 37 counts the places | not proven |
| That the class counts match the manuscripts | They come from 3 published translations, named in data/SOURCES.md | not proven |
| That the Buddha spoke these words | Lean checks the pinned edition, not the past | not proven |
| That a paraphrase matches its source | Lean cannot read the source; each reading links to it and waits for a 2nd reader | not proven |

All 15 claims with their proofs: [docs/what-is-proven.md](docs/what-is-proven.md).
<!-- claims:end -->

## The readings

7 topics: the mind, action and its result, the self, craving, the path, monastic life and liberation. Each topic holds readings from Theravada, Dharmaguptaka and Mulasarvastivada sources, in our own words, with a link to the source. The site shows Sarvastivada works, such as the Udanavarga, in 1 group with the Mulasarvastivada ones. Where 2 readings seem to disagree, the site shows an "apparent tension" and picks no side.

`lake exe scripture text pali` prints the Pali as Lean holds it.

## What is inside

| Part | Where |
| --- | --- |
| The pinned texts and rule counts, their hashes and licenses | [data/SOURCES.md](data/SOURCES.md) |
| The readings | [data/readings](data/readings) |
| The proofs | [DhammapadaLean](DhammapadaLean) |
| The checks CI runs | [tools/ci.sh](tools/ci.sh) |
| The site | [docs](docs), served by GitHub Pages |

The shared parts come from [scripture-in-lean-template](https://github.com/Solarity-AI/scripture-in-lean-template).

## License

Free to download and use, personally or inside your organization, under the [Solarity AI Use License](LICENSE). Selling, redistributing or publishing modified versions needs written permission from Solarity AI LLC.

The pinned texts keep their own terms, listed in [data/SOURCES.md](data/SOURCES.md).

---
Made by [Solarity AI](https://solarityai.com) · Always Better.
© 2026 Solarity AI LLC. Solarity AI™ and the Solarity AI logo are trademarks of Solarity AI LLC. Free to use under the [Solarity AI Use License](LICENSE); see [TRADEMARKS.md](TRADEMARKS.md).
