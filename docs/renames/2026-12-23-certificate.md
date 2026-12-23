# Visibility certificate of 23 December 2026

The commit `96014b4` ("Make four helpers of the map quotient and of its graph public"), for version
`1.1.3`, changes two modules of the library, `BGW.RandomMaps.LabelledMobileAuxBase` and
`LabelledMobileAuxContour`. It makes four private declarations public and gives each a docstring;
no declaration is renamed otherwise. The table
[`2026-12-23-public-helpers.tsv`](2026-12-23-public-helpers.tsv) has four rows: no
compiler-generated auxiliary changes name. The commit also adds a consumer test,
`BGWTest/MapQuotientNarrow.lean`. The version is set by the next commit, `ecdc698`, which changes
no Lean source.

## Method

1. **Comparison of the whole library.** A Lean program loaded the compiled library at `1.1.2` (a
   tree of commit `30873ea`) and at `96014b4`, with all 2,747 modules of `BGW`, and compared every
   constant after replacing the four old names by the new ones: kind, universe parameters, type,
   value (the proofs of theorems included), unfolding height and safety, with binder names and binder
   kinds. A second run compared what an importing module sees. As a control, the program was also run
   on the module `LabelledMobileAuxContour` without the renaming, where it reports the differences.
2. **Sweep of every active record.** `freeze_check.py check-many` checked the 417 active records
   against the tree at `96014b4`, whose Lake configuration and dependencies are those of `1.1.2`.
   Seven records were checked a second time, one Lean session at a time, because parallel sessions
   had met on Lake's configuration lock.
3. **Full check.** `python3 scripts/check.py` at `ecdc698`, in a clean clone.
4. **Successors.** All 417 records were recorded again at `ecdc698` (clean tree), with the files,
   modules and declarations of their predecessors, through `freeze_check.py`'s own probe and
   writer; predecessor and successor entries were compared key by key.

## Result

- **Whole library:** the 70,634 constants of `BGW` are identical after the renaming. An importing
  module sees the 24,783 constants that it saw at `1.1.2`, unchanged, and the four new ones.
- **Sweep:** 414 of the 417 records pass at `96014b4`: every entry and every dependency `.olean`
  digest is unchanged. The other three are exactly the records that contain one of the four
  constants.
- **Full check:** passed. Axiom audit: 71,661 constants from 2,777 modules; lint: 0 errors in
  43,594 declarations; 345 consumer files.
- **Successors:** in the 414 records, no entry changes and no key appears or disappears; only the Lake
  configuration (the version) differs. In the other three, the keys of the four constants change
  name, and the entries that mention one of them have a new SHA-256; by the comparison of the
  whole library, they are equal to the old ones after the renaming. They are the values of
  `OrientedRootedBipartiteMap`, `OrientedRootedBipartiteMap.elim`,
  `OrientedRootedBipartiteMap.ofRaw` and `mapSimpleGraph`. No dependency `.olean` digest changes.

| Record | Entries | Changed entries | Renamed keys | Successor SHA-256 | Predecessor (`bbc5931`) SHA-256 |
| --- | ---: | ---: | ---: | --- | --- |
| `PS15E_LabelledMobile` | 540 | 4 | 5 | `3a1d6316e112c72aaeef4a0437ed90ac1ca627517d84c0c052d496745e110eeb` | `52ef73e0a8d69a9494de63d94e38007e8f03c12c176a547c118a9b50a11e80f7` |
| `PS15F_1_ScoopSplit` | 378 | 3 | 3 | `d8144296d62db7ac6e5a798a13958a1931e1c74175081546c5e58beaddfe7d53` | `36d6995fd823851208b8e08923ab7fede186f81d07e6664765de5db418e624bc` |
| `PS15J_PlanarRotationComparison` | 89 | 2 | 3 | `eb566c2916f58776a2f64a72c8d4fc48d74b816490fff803a0903e2c94cf7275` | `8135a7d6fae1dc3f676a8924a936cadc59eab33b6ca0c42f19ab06c898b7b30f` |

## Files

The evidence is kept in the local campaign archive, under `records/freeze-staging-1.1.3/`:
`tools/CompareVersions.lean` and `evidence/whole-library-comparison/` (the comparison and its
control), `evidence/sweep-96014b4.jsonl` and `sweep-96014b4-rerun7.jsonl` (the sweep),
`evidence/check-ecdc698.log` (the full check), `evidence/successors-ecdc698.log` (per record:
successor and predecessor SHA-256, changed, appeared and vanished keys), `successors-ecdc698/` (the
successor records) and `tools/successors.py` (the script that wrote them).
