# Freeze certificate of 21 December 2026

Version `1.1.2` adds one module, `BGW/RandomMaps/MapComputation.lean` (commit `e494c0a`, and five
lemmas on the graph of a map, the shifted labels and the joint law of shape, bridges and sign in
later commits, up to `bbc5931`), with nineteen public
computation lemmas for the map quotients of `BGW.RandomMaps`; an ordinary-import consumer test,
`BGWTest/MapComputationNarrow.lean` (`079bd04`, extended with the later lemmas); the version (`28d7426`); and one
line of `scripts/check_imports.py` (`5c34546`), which gives the new module the closure allowance
that the labelled-mobile modules already hold (it reaches `BGW.Multitype.TwoType.Basic` and
`JansonStefansson` through `BGW.RandomMaps.LabelledMobile`). No existing declaration, name,
visibility, `@[expose]` attribute, import or pin changes, so no renaming table is needed. The
proof-only `import all` allowances of the new module are recorded in
[`2026-12-21-map-computation.md`](2026-12-21-map-computation.md).

This certificate states which freeze records of the library change with this version.

## Method

1. **Sweep of every active record.** `freeze_check.py check-many` checked the 416 active records
   against a clean tree at `e494c0a`, whose Lake configuration and dependencies are those of
   `1.1.1`.
2. **Full check.** `python3 scripts/check.py` at `bbc5931` (clean tree): imports, build, test
   suppliers, the 344 consumer files, the axiom audit and the lint.
3. **Successors.** All 416 records were recorded again at `bbc5931` (clean tree), with the files,
   modules and declarations of their predecessors, through `freeze_check.py`'s own probe and
   writer, each with a `replaces` link to its predecessor; predecessor and successor entries were
   compared key by key.
4. **New record of a supplier.** `BGW.RandomMaps.LabelledMobileAuxBridgeLaw`, the fourth
   supplier of the proof-only `import all`, was listed in no record. It was recorded at `bbc5931`
   (clean tree) as `MC112_LabelledMobileAuxBridgeLaw.json`, freezing the whole file by text
   (`freeze_check.py record --file`), since its two helpers used by the new module,
   `bridgeSignEquiv` and `card_BridgeChoices_product`, are private.

## Result

- **Sweep:** 416/416 records pass at `e494c0a`: every entry and every dependency `.olean` digest is
  unchanged.
- **Full check:** passed. Axiom audit: 71,661 constants from 2,777 modules; lint: 0 errors in
  43,594 declarations.
- **Successors:** in all 416, no entry changes, no key appears or disappears, and every dependency
  `.olean` digest is identical; only the Lake configuration hash (version `1.1.2`) differs.
- **New record:** `MC112_LabelledMobileAuxBridgeLaw.json`, SHA-256
  `69d09a8d63212f14528e32e95ef696ed8e79528936429dddae72f29966f8e228`, one file frozen whole.

## What this certificate does not cover

- **Proofs** of theorems are not recorded; the new module's lemmas are covered by the full check
  (build, axiom audit, consumer test), not by a freeze record.
- **Scope.** The comparison covers the constants that the freeze records reach.

## Files

The evidence is kept in the local campaign archive, under `records/freeze-staging-1.1.2/`:
`evidence/sweep-e494c0a.jsonl` and `.log` (the sweep), `evidence/check-bbc5931.log` (the full
check), `evidence/successors-bbc5931.log` (per record: successor and predecessor SHA-256, changed,
appeared and vanished keys, `.olean` digests), `successors-bbc5931/` (the successor records),
`new-bbc5931/` (the new record) and `tools/successors.py` (the script that wrote the successors).
The earlier runs at `5c34546` are superseded by these.
