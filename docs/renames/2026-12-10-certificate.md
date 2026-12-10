# Visibility certificate of 10 December 2026

The commit `4e5a60a` ("Make the boundary-map carrier of BGW.RandomMaps public"), for version
`1.1.0`, changes seven modules of `BGW.RandomMaps`. It makes 34 private declarations public,
renames five of them, and marks 50 definitions `@[expose]`. The table
[`2026-12-10-public-map-api.tsv`](2026-12-10-public-map-api.tsv) has 43 rows: the 34 authored
declarations and nine compiler-generated auxiliaries, whose names lose their `_private` prefix
when the definition that generated them is exposed. Three of these nine were found by this
certificate (see (c) below); the candidate's table had 40 rows.

This certificate states which freeze records of the library change with this commit and what
changes in them. The freeze records hash, for each frozen declaration, its type and, transitively,
the types and definition values of the project declarations it uses (format 5: the structure of
the Lean expressions, constants under their full raw names, binder names included). A private
constant is recorded under its raw name `_private.<module>.0.<name>`, so making it public changes
the name under which it is recorded and the bytes of every entry that refers to it, even when
nothing else changes.

## Method

1. **Sweep of every active record.** `freeze_check.py check-many` checked the 416 active records
   against the tree at `4e5a60a`. That commit changes only Lean sources and the rename table: its
   Lake configuration and dependencies are those of `1.0.1`, recorded in every record, so the
   check compares every entry and every dependency `.olean` digest. A record that passes there
   has the same entries at `1.1.0`, whose version commit changes only `lakefile.toml` and
   `CITATION.cff`.
2. **Old and new text of each changed record.** For each record that failed the sweep,
   `scripts/successor_equality.py` printed every entry of the record (`pp.all`, nothing elided),
   with its key and text renamed back through the table, twice: in the worktree built at
   `4e5a60a`, and in the same worktree with the seven modules restored to their `1.0.1` text and
   rebuilt (`git diff c41d68c -- BGW` empty), where `freeze_check.py check` first confirmed that
   these records pass. `diff -r` and a word-level `git diff` then compare the two printouts
   entry by entry.
3. **Successors.** `freeze_check.py record` recorded each changed record again at the `1.1.0`
   commit, with the same modules and declarations. Comparing predecessor and successor lists
   every entry whose SHA-256 changed, and every key that appears or disappears.

## Result

**Sweep.** 410 of the 416 active records pass at `4e5a60a`: every entry and every dependency
`.olean` digest is unchanged. This includes the three other records that reach
`BGW.RandomMaps` (`PS15E_FaceDegreeOrbit`, `PS15E_LabelledMobile`, `PS15F_0_ScoopEuler`): they use
`orbit` and `RotationConnected`, which are only exposed, and exposing a definition changes no
recorded entry. Six records change; they are exactly the records that contain one of the
renamed constants.

**Baseline.** In the restored `1.0.1` sources, all nine records that reach `BGW.RandomMaps` pass
(`freeze_check.py check-many`, 9/9).

**Changed records.** In both trees, every key of each record is found after renaming back
(no key missing or extra, apart from the one new constant below), and every dependency `.olean`
digest is unchanged (the same Mathlib build).

| Record | Entries | Entries whose printed text differs | Word-level differences after renaming back |
| --- | ---: | ---: | --- |
| `PS15J_PlanarRotationComparison` | 89 | 3 | none (line wrapping only) |
| `PS15I_A_SimpleBoundaryTriangulationEnumeration` | 108 | 12 | (a) ×4, (b) ×4 |
| `PS15F_2_ScoopGlue` | 262 | 44 | (a) ×5, (b) ×5 |
| `PS15F_1_ScoopSplit` | 378 | 44 | (a) ×5, (b) ×5 |
| `PS15H_ScoopLaw` | 494 | 46 | (a) ×3, (b) ×3 |
| `PS15I_ScoopBoltzmannTriangulation` | 445 → 446 | 49, and 1 new | (a) ×5, (b) ×5, (d); see also (c) |

Most printed differences are line wrapping: a raw private name is longer than the public one, so
`pp` breaks the line elsewhere. `git diff --no-index --word-diff` compares the printouts word by
word, ignoring line breaks; the only words that differ are these:

- **(a) Binder names in the quotient observables.** The values of `BoundaryMap.perimeter`,
  `IsSimpleBoundary`, `innerVertexCount`, `IsTriangulation` and `BoundaryMap.scoopSplit` pass
  `fun R _ => R.perimeter_eq_of_iso` (and so on) to `BoundaryMap.elim`, where `1.0.1` wrote
  `fun _ _ => perimeter_iso`. The terms are the same up to the renaming and the name of the
  first bound variable (`x` became `R`); they are α-equivalent.
- **(b) The renamed lemmas take the first map explicitly.** The types of
  `RawBoundaryMap.perimeter_eq_of_iso`, `isSimpleBoundary_eq_of_iso`,
  `innerVertexCount_eq_of_iso`, `isTriangulation_eq_of_iso` and `scoopSplit_eq_of_iso` bind `R`
  as an explicit argument where `perimeter_iso`, … bound `{R S}` implicitly. The propositions are
  otherwise the same, and the uses in (a) apply them to the same arguments.
- **(c) Three generated proofs change their names only:** `criticalExposureGamma._proof_1`,
  `criticalExposureXi._proof_1` and `criticalExposureMeasure._proof_1` were private auxiliaries
  and are public now that their definitions are exposed. They were missing from the candidate's
  rename table: the first comparison of `PS15I` reported them as three missing and three extra
  keys. They were added to the table, and with it they pair up with identical text.
- **(d) One proof constant is replaced.** In the value of `criticalExposureWeight`, the proof of
  `Nat.AtLeastTwo (11 + 1)` for the numeral `12` was the private `criticalQ._proof_1` (Lean
  reused an existing auxiliary with the same statement). In the exposed body, which presumably
  may not refer to a private constant, Lean generated `criticalExposureWeight._proof_1`, with the
  same statement; `criticalQ._proof_1` is still recorded, through `criticalQ`. The two proofs
  are of the same proposition, so the two values are definitionally equal (proof irrelevance).
  This is the one new key (445 entries become 446).

No type of a public declaration of `1.0.1` changes, and no value changes beyond (a), (c) and
(d).

**Successors.** In each of the six records, the entries whose SHA-256 differs between predecessor
and successor are exactly the entries whose `1.0.1` text mentions one of the 43 renamed
constants (or is one): an entry that mentions one necessarily changes, and the two counts are
equal (5, 14, 61, 61, 64 and 75), plus the one new key of (d). No other entry and no dependency
`.olean` digest changes; the Lake configuration differs only in `lakefile.toml` (the version).
The six successors pass `freeze_check.py check` at `1.1.0`.

## Successor records

Recorded at `831840e` (clean tree) with `freeze_check.py record`, same modules and declarations
as the predecessors; listed with their predecessors in the freeze-record index of the
development repository (`docs/evidence/FREEZE_RECORDS.md`, section "Version 1.1.0").

| Record | Successor SHA-256 | Predecessor (`b24c6fd`) SHA-256 |
| --- | --- | --- |
| `PS15F_1_ScoopSplit` | `6628e3315911c029802175c1be0c26ac64005256a9be9973d64924d1b304a20f` | `ee23e4299abd073f8bb86d5e1d780aeca65ca93f00d1722cc9e2c145dd32c14c` |
| `PS15F_2_ScoopGlue` | `b1735b3fa4f12bc63d97b09199dd530e46de44f9d141214bcb86f85dca464fd5` | `aa23722a459e5b131946bfec474de354d18595895cfc4a33305c9695db1e8d4e` |
| `PS15H_ScoopLaw` | `f4fc30711f735f41b22aff1f5d7f596352e3f93717b7f24b65a6f2516ce52a96` | `59eca79f45f816a30b7da82500391ae58a55cfe6fbe5e755d55897edfc32fff0` |
| `PS15I_A_SimpleBoundaryTriangulationEnumeration` | `993f95ea0cd5388e6b6a7cf306d6ff43fa4c31cf5035b3cc28fbd8739c1c3a27` | `69c2972f9c63c77d8f218fb588701334ca7bec8e28b50caffe358c4b87277056` |
| `PS15I_ScoopBoltzmannTriangulation` | `0c55fb310928f2fc344ff007c81691f470df2b6ac69bd625a1772077e7516ec7` | `c2f8092044b62615dd468599b183e568cfb777f1a47295435fb12acf4e905adb` |
| `PS15J_PlanarRotationComparison` | `f1b853cabed02814a331acedfbf32401cd0323f634a992efd7f8fcd85ff98d48` | `49e58046c27180d5337385956a835663ddb5389bedf4b04d7987b4132932a974` |

## What this certificate does not cover

- **Printed text, not structure.** Step 2 compares Lean's `pp.all` text, while format 5 hashes the
  structure of the expressions. The printed text shows binder names after sanitizing
  (`x✝`), so a change of the hygiene number of an inaccessible binder name is invisible there.
  Step 3 rules out such a change in every entry that does not mention a renamed constant; inside
  the entries that do, it would not be seen.
- **Definitional heights** are not part of the records. Exposing a definition may change the
  heights computed for the definitions that use it; this certificate says nothing about them.
- **Proofs** of theorems are not recorded, and the `@[expose]` attribute itself is not recorded:
  exposing a definition without renaming anything changes no record entry.
- **Scope.** The comparison covers the constants that the freeze records reach. Together the six
  records reach the values of all 50 exposed definitions, so every generated auxiliary that
  their bodies use was seen; auxiliaries used only inside proofs of theorems were not.

## Files

The evidence is kept in the local campaign archive, under `records/freeze-staging-1.1.0/evidence/`:
`sweep-4e5a60a.jsonl` (the sweep, one JSON line per record), `sweep-old-c41d68c-randommaps.jsonl`
(the baseline), `map-1.1.0.tsv` (the table in the three-column form that
`successor_equality.py` reads), and the printouts `old/`, `new/` and `new2/` (`PS15I` printed
again with the completed table), one text file per entry.
