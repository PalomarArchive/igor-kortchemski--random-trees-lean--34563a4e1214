/-
Copyright (c) 2026 Igor Kortchemski. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Igor Kortchemski
-/
module

import BGW.RandomMaps.LabelledMobile

/-!
# Ordinary-import checks for the helpers of the map quotient and of its graph

The four helpers made public in `1.1.3` are visible from the documented module
`BGW.RandomMaps.LabelledMobile`, under their names and with their types.
-/

namespace BGWTest.MapQuotientNarrow

open BGW.RandomMaps

example (m : ℕ) : Equivalence (@RawOrientedRootedMapIso m) :=
  rawOrientedRootedMapIso_equivalence m

example (m : ℕ) : Setoid (RawOrientedRootedMap m) := orientedRootedMapSetoid m

example {m : ℕ} (R : BDGJSRotationSystem m) : Std.Symm (mapAdj R) := mapAdj_symm R

example {m : ℕ} (R : BDGJSRotationSystem m) : Std.Irrefl (mapAdj R) := mapAdj_irrefl R

end BGWTest.MapQuotientNarrow
