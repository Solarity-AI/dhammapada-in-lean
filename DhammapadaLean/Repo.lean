/-
  SPDX-FileCopyrightText: 2026 Solarity AI LLC <https://solarityai.com>
  SPDX-License-Identifier: LicenseRef-Solarity-AI-Use
-/
import DhammapadaLean.generated.Topics
/-! Everything the site shows. The proofs and their tables follow in part 2. -/
namespace DhammapadaLean
open Scripture

def repo : Repo := { canon, texts, schools, topics, tables := [] }

end DhammapadaLean
