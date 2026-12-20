# Visibility certificate of 20 December 2026

The commit `72b3d28` ("Make eight helpers of BGW.Combinatorics.NonCrossing and
BGW.Multitype.TwoType public"), for version `1.1.1`, changes four modules. It makes eight private
declarations public and removes `no_expose` from `ordinaryResidualClockLaw`; no declaration is
renamed. The table [`2026-12-20-public-helpers.tsv`](2026-12-20-public-helpers.tsv) has 15 rows:
the eight authored declarations and seven compiler-generated auxiliaries whose names lose their
`_private` prefix (`subcriticalRowPMF._proof_1`, `subcriticalRowPMF.congr_simp`,
`zeroPadTime._proof_1`, `zeroPadTime._proof_2`, `zeroPadTime.eq_1`, `zeroPadFun.eq_1`,
`ordinaryResidualClockLaw._proof_1`).

This certificate states which freeze records of the library change with this commit and what
changes in them. As in the [certificate of 10 December 2026](2026-12-10-certificate.md), a private
constant is recorded under its raw name `_private.<module>.0.<name>`, so making it public changes
the name under which it is recorded and the bytes of every entry that refers to it.

## Method

1. **Sweep of every active record.** `freeze_check.py check-many` checked the 416 active records
   against the tree at `72b3d28`, whose Lake configuration and dependencies are those of `1.1.0`.
   A record that passes there has the same entries at `1.1.1`, whose version commit `3760ab2`
   changes no Lean source.
2. **Structural comparison.** The printed-text tool `scripts/successor_equality.py` predates the
   structural format 5 of the records, so this comparison was made on the expressions
   themselves. A Lean script (kept with the evidence) serializes, for every entry of the eight
   changed records (768 entries: the type, and the value of each definition), the complete
   expression: constants with their universe levels, binder names and binder information,
   literals and metadata. It ran in the tree at `3760ab2` (the new names mapped back to the old
   private constants through the table) and in a clean worktree at `17bf1d7` (`1.1.0`), where
   `freeze_check.py check-many` first confirmed that the eight records pass (8/8). The two
   serializations are compared entry by entry.
3. **Successors.** All 416 records were recorded again at `3760ab2` (clean tree), with the
   modules and declarations of their predecessors, through `freeze_check.py`'s own probe and
   writer. Comparing predecessor and successor lists every entry whose SHA-256 changed, and every
   key that appears or disappears.

## Result

**Sweep.** 408 of the 416 active records pass at `72b3d28`: every entry and every dependency
`.olean` digest is unchanged. Eight records change; they are exactly the records that contain
one of the renamed constants.

**Structural comparison.** Of the 768 entries, 764 are identical after renaming back, binder
names included. The other four differ in one constant only:

- **One proof constant is replaced.** The value of `paddedOrdinaryExcursionLimitLaw` needs a
  proof of `Nat.AtLeastTwo (1 + 1)` for the numeral `2`. In `1.1.0`, where the matching proof
  `zeroPadTime._proof_1` was private, Lean generated `paddedOrdinaryExcursionLimitLaw._proof_1`;
  now it reuses the public `zeroPadTime._proof_1`. The two constants have the same type (their
  serializations are identical), so the values are definitionally equal (proof irrelevance). This
  is the converse of case (d) of the 2026-12-10 certificate. The four entries are the value of
  `paddedOrdinaryExcursionLimitLaw`, and, through it, the value of `ordinaryTreeExcursionClockLaw`
  and the type of `ordinaryTreeExcursionClockLaw._proof_1`; the fourth is the type of
  `paddedOrdinaryExcursionLimitLaw._proof_1` itself, which no longer exists.

No type of a public declaration of `1.1.0` changes, and no value changes beyond the renaming and
this replaced proof.

**Successors.** The 408 records that pass are identical to their predecessors in every entry and
dependency `.olean` digest; only the Lake configuration (the version) differs. In each of the eight
changed records, the entries whose SHA-256 differs are exactly the entries whose `1.1.0` value or
type mentions one of the renamed constants (or is one), plus, in `PS9I_OrdinaryVervaat`, the
three entries that mention the replaced proof, whose own key disappears. No key appears, and no
dependency `.olean` digest changes.

| Record | Entries | Changed entries | Successor SHA-256 | Predecessor (`f490f6f`) SHA-256 |
| --- | ---: | ---: | --- | --- |
| `PS8N_R17BrownianReductions` | 241 | 4 | `3655ac6bc6cedffc46b7159ba5a04b44beb83bdcbd6b86585549b825dadbba94` | `e1ef2a9fdf7607c25d0fb1bb154feb453bbc89bb854876468b96d31f001e98eb` |
| `PS9G_JointBridgeLimit` | 255 | 10 | `df0dbe8c9f8d9c93fd83b95d8e743da99f93646aa71712c459ec13ce720d36fe` | `2904f10523d2a9dfb47348029980ca5e522a776d4c93ac220233dd1c03b9d27a` |
| `PS9I_OrdinaryVervaat` | 311 | 21 (and 1 removed) | `34c96f6240e1487371af47ce9285c89d69927ab68d4cd1a573218bbc4fdf768f` | `737c586bc50b8afdb6f09f2fae09c915a6f87b820b9d6a28d5930b0757a69599` |
| `PS9J_R17Rows` | 315 | 4 | `95677a0f138cfe71a69c89a643e49520e16c20216ccfea9505af4dbdf310b173` | `e5d85ee99e498bcdc4d46b4a5ac18a181f0f4d2480d3e96ddb8ec825697e5a83` |
| `PS9K3_GeodesicKreweras` | 43 | 4 | `f2df34d269194afc4a06b311433a41cbb60d7ecffc948ccf96512bc0b2c2be3a` | `ded8973dd256d3182954914b09b277803eed7c91d63d07113babae42eae1b3f4` |
| `PS9K_R17Factorization` | 163 | 4 | `a4f3ddd2286bbbe14ec19773d32238b39868b96f20b9b46106d4981c320b6cb6` | `7b5bd219cb5792f513c6e307bf7f02bde9e2f4cf073af912dc00790e995006a2` |
| `PS9L_R17ZeroDensity` | 338 | 8 | `19a29530bf8fdc9f2b0983cf50d0b20edf5c309d05c744e6b7628051c8acf4a0` | `b9cfd12141f94b3e09460b4c4f1d9fef727ca50dda9ccbe09df528932bf73f69` |
| `PS9M_R17BrownianRegime` | 223 | 4 | `1c14dbdc6daa4843c41363a84c7988976f915cc9b69f52073d57bdb54c4db08b` | `cb8355e716542c9c25961e5936503ec97ef8555daa675cbba014831636268f3e` |

## What this certificate does not cover

- **Definitional heights** are not part of the records; exposing `ordinaryResidualClockLaw` may
  change the heights computed for the definitions that use it.
- **Proofs** of theorems are not recorded, and the `@[expose]` attribute is not recorded.
- **Scope.** The comparison covers the constants that the freeze records reach.

## Files

The evidence is kept in the local campaign archive, under `records/freeze-staging-1.1.1/evidence/`:
`sweep-72b3d28.jsonl` (the sweep, one JSON line per record), `sweep-old-17bf1d7-changed8.jsonl`
(the baseline), `structural/` (the Lean script, the 768 keys, the map, and the two
serializations `out-old.txt` and `out-new.txt`), `successors-report.json` (per record: the changed,
appeared and disappeared keys) and `SUCCESSORS.before.json`.
