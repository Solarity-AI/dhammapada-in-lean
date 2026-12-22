<p align="center"><a href="https://solarityai.com"><img src="docs/assets/solarity-ai-logo.png" alt="Solarity AI" height="44"></a></p>

# Dhammapada in Lean

**Live site: https://solarity-ai.github.io/dhammapada-in-lean/**

The 423 verses of the Dhammapada in Pali and in English, pinned unchanged, beside 48 cited readings from Theravada, Dharmaguptaka and Mulasarvastivada sources on 7 topics.

> ⚠ **Draft, not yet checked by scholars.** Readings are paraphrases of their sources, shown with no verdict.

## Start

```sh
git clone https://github.com/Solarity-AI/dhammapada-in-lean && cd dhammapada-in-lean && bash start.sh
```

It builds the proofs and runs every check. `bash start.sh --serve` also shows the site at http://localhost:8000. You need git, Python 3.9 or newer, and Lean ([elan](https://github.com/leanprover/elan); `start.sh` prints the install line when it is missing).

## What is proven, and what is not

<!-- claims:start -->
| Claim | Theorem | File |
| --- | --- | --- |
| The Pali text has 423 verses | `canon_verses` | [DhammapadaLean/generated/Texts.lean](DhammapadaLean/generated/Texts.lean) |
| Müller's English has the same chapters and verse numbers, with the 9 verses he joins to the verse before named | `textMuller_matches` | [DhammapadaLean/generated/Texts.lean](DhammapadaLean/generated/Texts.lean) |
| Every verse a reading cites exists, every reading's rules can be followed together, and all 3 schools are present in each of the 7 topics | `topics_ok` | [DhammapadaLean/generated/Topics.lean](DhammapadaLean/generated/Topics.lean) |
| The repo holds 48 readings | `reading_count` | [DhammapadaLean/generated/Topics.lean](DhammapadaLean/generated/Topics.lean) |

| Not proven | Why |
| --- | --- |
| Which school reads the text rightly | Readings are shown side by side, with no verdict |
| That a paraphrase matches its source | Lean cannot read the source; each reading links to it and waits for a 2nd reader |

All 4 claims with their proofs: [docs/what-is-proven.md](docs/what-is-proven.md).
<!-- claims:end -->

## The readings

7 topics: the mind, action and its result, the self, craving, the path, monastic life and liberation. Each topic holds readings from Theravada, Dharmaguptaka and Mulasarvastivada sources, in our own words, with a link to the source. Where 2 readings seem to disagree, the site shows an "apparent tension" and picks no side.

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
