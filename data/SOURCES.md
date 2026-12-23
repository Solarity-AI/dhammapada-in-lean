<!-- SPDX-FileCopyrightText: 2026 Solarity AI LLC <https://solarityai.com> -->
<!-- SPDX-License-Identifier: LicenseRef-Solarity-AI-Use -->
# Sources

Every file is pinned: `tools/ci.d/pins.sh` compares its SHA-256 hash with this page, and `tools/pin.py` compares the texts with `data/SHA256SUMS` too. `python3 data/fetch.py` downloads the 2 texts and the passages again and compares them with the pinned files.

| File | Text | Taken from | License | SHA-256 |
| --- | --- | --- | --- | --- |
| data/text/pali.tsv | Dhammapada, Pali, Mahasangiti edition, 423 verses | [suttacentral/bilara-data](https://github.com/suttacentral/bilara-data/tree/8105c9fa86e604e7aa7399fc3b2453faceac9686/root/pli/ms/sutta/kn/dhp), commit 8105c9f | [Public domain](https://creativecommons.org/publicdomain/mark/1.0), as SuttaCentral states | fc5bce2d99628a15a41cbc53731185ede81193b5e125164830c829165fd97849 |
| data/text/muller.tsv | Dhammapada, English, F. Max Müller, 1881, 414 numbered paragraphs for 423 verses | [Project Gutenberg 2017](https://www.gutenberg.org/ebooks/2017) | Public domain in the United States | 1ec0868176c0c22bbb6ee36dcd58dfa90886d419b4b93f9dc3bed10f246abcbe |
| data/passages/suttas.tsv | Pali: 1 sentence of DN 16, 22 lines of SN 12.1, 28 closing lines of the Dhammapada | [suttacentral/bilara-data](https://github.com/suttacentral/bilara-data/tree/8105c9fa86e604e7aa7399fc3b2453faceac9686/root/pli/ms/sutta), commit 8105c9f | [Public domain](https://creativecommons.org/publicdomain/mark/1.0), as SuttaCentral states | 6ff1a6887c4aba8656227d0d3565555f796cd1c64fcb742443966a4992771dfe |
| data/rules/pratimoksha.tsv | The number of rules in the 8 classes, for 3 schools | Counted from 3 translations, below | Numbers only, no text | 884c2045295be49c3855490acd4e5af3944c28d3a94bce398644f7168347d800 |

What was changed:

- Texts: each verse is 1 line, `dhp <chapter>:<verse>`, a tab, then the verse. The verses are numbered through the whole book, 1 to 423. A line break became 1 space. The story titles and the closing words of each chapter are left out of the Pali verses.

- Müller prints 9 pairs of verses as 1 paragraph, such as 58 and 59. The paragraph stands under the 1st number; `data/repo.json` and the site name the 2nd.

The rule counts:

| School | Counted from |
| --- | --- |
| Theravada | The Patimokkha, translated by Thanissaro, [Access to Insight](https://www.accesstoinsight.org/tipitaka/vin/sv/bhikkhu-pati.html) |
| Dharmaguptaka | The Pratimoksha of the Dharmagupta school, in Samuel Beal, A Catena of Buddhist Scriptures from the Chinese, 1871, [Internet Archive](https://archive.org/details/buddhistscriptur00bealuoft) |
| Mulasarvastivada | The Tibetan Pratimoksha, translated by Satis Chandra Vidyabhusana, 1915, [dhammatalks.net](https://www.dhammatalks.net/suttacentral/sc2016/sc/en/bo-mu-bu-pm.html) |

The numbers are typed in from these translations. In the Mulasarvastivada edition the headings, added by its SuttaCentral editor, number the training rules 1 to 108, but the closing words of the text say 112; this repo uses 108. Other published totals:

- 253 for the Mulasarvastivada list: Samuel Beal, the same book, page 205 (for Tibet), and [Wikipedia, Vinaya](https://en.wikipedia.org/wiki/Vinaya). Both give the total only. 4 + 13 + 30 + 90 + 4 + 112, without the undecided cases and the ways to settle disputes, also adds up to 253; this sum is our own.

- 220 for the Theravada list, without the 7 ways to settle disputes: Narada Thera, [note 5 to verse 185](https://archive.org/download/DhammapadaWithNotes/Dhammapada%20with%20notes_djvu.txt).

The closing verses of the Dhammapada in other editions: by the [notes of Anandajoti Bhikkhu's edition](https://ancient-buddhist-texts.net/Buddhist-Texts/K2-Dhammapada-New/26-Brahmana.htm), the Thai edition gives other numbers for chapters 5, 12, 14, 20, 24 and 26, and the Pali Text Society edition leaves these verses out.

For 2 collections the school comes from scholars, not from the text itself: the Dirgha Agama as Dharmaguptaka ([Dharma Pearls](https://canon.dharmapearls.net/01_agama/dirgha/index.html)) and the Udanavarga as Sarvastivada ([Wikipedia, Udanavarga](https://en.wikipedia.org/wiki/Udanavarga), after John Brough). Vasubandhu's Abhidharmakosha sums up the Sarvastivada Abhidharma and often criticizes it ([Wikipedia, Abhidharmakosha](https://en.wikipedia.org/wiki/Abhidharmako%C5%9Ba-bh%C4%81sya)), so it stands with the Sarvastivada works.

A newer English translation by Bhikkhu Sujato is free to use (CC0). Its translator asks that it not be used in AI-derived technologies, so this repo leaves it out.

Readings are our own paraphrases; each names its source and links to it in `data/readings/`.
