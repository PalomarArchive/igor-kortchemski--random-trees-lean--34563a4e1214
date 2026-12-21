# Proof-only `import all` record of 21 December 2026

The commit `e494c0a` adds one module, `BGW/RandomMaps/MapComputation.lean`, for version `1.1.2`.
It has nineteen public computation lemmas (fourteen in `e494c0a`; two adjacency lemmas, two label-shift lemmas and one joint-law lemma added before release) and changes no existing declaration. The library has no
central register of `import all` allowances (the checkers `scripts/check_imports.py` and
`scripts/import_layers.py` only parse the syntax), so this file is the contract record required by
the "Proof-only `import all`" item of `AGENTS.md` (Astra D97).

## Allowances

| Importer | Supplier | Use |
| --- | --- | --- |
| `BGW.RandomMaps.MapComputation` | `BGW.RandomMaps.LabelledMobileAuxBase` | proofs only (`rfl` on private bodies) |
| `BGW.RandomMaps.MapComputation` | `BGW.RandomMaps.LabelledMobile` | proofs only (`rfl` on private bodies) |
| `BGW.RandomMaps.MapComputation` | `BGW.RandomMaps.LabelledMobileAuxContour` | proofs only (`Iff.rfl` on the body of `mapAdj`) |
| `BGW.RandomMaps.MapComputation` | `BGW.RandomMaps.LabelledMobileAuxBridgeLaw` | proofs only (the private `bridgeSignEquiv` and `card_BridgeChoices_product`, in the proof of `shapeBridgeSignLaw_map_localBridges_apply`) |

Each is one named importer and one named supplier. The importer also has an ordinary
`public import BGW.RandomMaps.LabelledMobile`. No aggregator imports the importer.

## Sealed suppliers

The active freeze records of the library (kept in the local campaign archive, `records/freeze/`)
that list these modules (checked by their module names in the JSON):

- `BGW.RandomMaps.LabelledMobileAuxBase`: `PS15E_LabelledMobile.json`.
- `BGW.RandomMaps.LabelledMobile`: `PS15E_LabelledMobile.json`, `PS15E_FaceDegreeOrbit.json`.
- `BGW.RandomMaps.LabelledMobileAuxContour`: `PS15E_LabelledMobile.json`.
- `BGW.RandomMaps.LabelledMobileAuxBridgeLaw`: no earlier record listed it. A new record,
  `MC112_LabelledMobileAuxBridgeLaw.json`, freezes the whole file (so the two private helpers
  used, `bridgeSignEquiv` and `card_BridgeChoices_product`, together with every other
  declaration of the file), at development commit `bbc5931`, alongside the successors of `1.1.2`
  (Astra ruling of 21 December 2026).

`PS15F_1_ScoopSplit.json` and `PS15J_PlanarRotationComparison.json` mention `LabelledMobile` in
their text but do not list it as a module. The new module is outside both suppliers and changes
neither, so these records are unchanged.

## Public interface preserved

No declaration of the suppliers is edited. The nineteen lemmas are new, and their types contain no
private constant: the probe
[`2026-12-21-map-computation-closure.lean`](2026-12-21-map-computation-closure.lean) collects
`Lean.Expr.getUsedConstants` of each type and prints any `Lean.isPrivateName` constant. Its output,
[`2026-12-21-map-computation-closure.out`](2026-12-21-map-computation-closure.out), is

```
checked 19 theorems; private constants in types: 0
```

## Other checks

- Consumer test `BGWTest/MapComputationNarrow.lean` (ordinary import only): compiles.
- `#lint only simpNF in BGW.RandomMaps` with the final module imported, at `bbc5931`: 0 errors in 846
  declarations (plus 976 automatically generated ones).
