# Changelog

## 1.1.3 — 2026-12-23

Development-Revision: `654b127e130e6d9808c0b79aa2ea968baf1ae441`

Patch release. Four helpers of `BGW.RandomMaps` that were `private` are now public, each with a
docstring. The purpose is the same as in `1.1.0` and `1.1.1`: the public definitions
`OrientedRootedBipartiteMap` (the type of rooted bipartite planar maps) and `mapSimpleGraph` (the
graph that gives their distances), whose values use these helpers, can be restated in a Comparator
Challenge under the names that they have here. No public declaration of `1.1.2` is renamed or
removed, and none changes its type. The values of `OrientedRootedBipartiteMap`, its `ofRaw` and
`elim`, and `mapSimpleGraph` change only in that they now use the public names; a Challenge that
restates them under the old private names must be updated with this version. The Lean and Mathlib
pins are those of `1.1.2`.

| Module | Declarations (now public, same names) |
| --- | --- |
| `BGW.RandomMaps.LabelledMobileAuxBase` | `BGW.RandomMaps.rawOrientedRootedMapIso_equivalence`, `orientedRootedMapSetoid` |
| `BGW.RandomMaps.LabelledMobileAuxContour` | `BGW.RandomMaps.mapAdj_symm`, `mapAdj_irrefl` |

Import them through the documented module `BGW.RandomMaps.LabelledMobile`.
[`docs/renames/2026-12-23-public-helpers.tsv`](docs/renames/2026-12-23-public-helpers.tsv) maps
each old private constant to the new one.

## 1.1.2 — 2026-12-21

Development-Revision: `f5d520a708e6994e1e1df7e58e5ce4a5f0f94a3d`

Patch release. One new module, `BGW.RandomMaps.MapComputation`, with nineteen public computation
lemmas for the rooted map quotients, the graph of a map, the shifted labels and the BDG/JS
sampling law. No existing declaration is
renamed, removed or changed. The Lean and Mathlib pins are those of `1.1.1`.

Import it directly as `BGW.RandomMaps.MapComputation`; no aggregator imports it. It uses a
proof-only `import all` of `BGW.RandomMaps.LabelledMobileAuxBase`, `LabelledMobileAuxContour`,
`LabelledMobileAuxBridgeLaw` and `BGW.RandomMaps.LabelledMobile`,
recorded in [`docs/renames/2026-12-21-map-computation.md`](docs/renames/2026-12-21-map-computation.md).

| Namespace | Declarations |
| --- | --- |
| `BGW.RandomMaps` | `mobileTheta_zero`, `mobileTheta_succ`, `outdegree_eq_rootDegree`, `forgetPoint_ofRaw`, `bdgjs_orientedEquiv_apply`, `unpointedVertexCount_ofRaw`, `orientedVertexCount_ofRaw`, `orientedRootedMapWeight_ofRaw`, `pointedMapWeight_eq_forgetPoint`, `shapeBridgeSignLaw_map_tree`, `mapAdj_iff`, `mapSimpleGraph_adj`, `shiftedLabel_eq`, `shiftedLabel_sub`, `shapeBridgeSignLaw_map_localBridges_apply` |
| `BGW.RandomMaps.OrientedRootedBipartiteMap` | `ofRaw_surjective`, `inductionOn` |
| `BGW.RandomMaps.RawOrientedPointedMap` | `forgetPoint_rotation`, `forgetPoint_rootDart` |

## 1.1.1 — 2026-12-20

Development-Revision: `f469675f530ba424e82300b3384e56a707ab7c5c`

Patch release. Eight helpers of `BGW.Combinatorics.NonCrossing` and `BGW.Multitype.TwoType` that
were `private` are now public, and `BGW.Multitype.TwoType.ordinaryResidualClockLaw` is exposed.
The purpose is the same as in `1.1.0`: public definitions whose values use these helpers
(`prefixPartition`, `rowPMF`, `ordinaryResidualClockLaw`, `zeroPad`) can be restated in a
Comparator Challenge, which cannot declare a private constant. No public declaration of `1.1.0`
is renamed or removed, and none changes its type. The Lean and Mathlib pins are those of `1.1.0`.

### Formerly private declarations

[`docs/renames/2026-12-20-public-helpers.tsv`](docs/renames/2026-12-20-public-helpers.tsv) maps
each old private constant to the new one, together with seven compiler-generated auxiliaries
(see below). None is renamed.

| Module | Declarations (now public, same names) |
| --- | --- |
| `BGW.Combinatorics.NonCrossing.GeodesicKreweras` | `BGW.Combinatorics.NonCrossing.prefixPartitionRaw`, `isNonCrossing_prefixPartitionRaw` |
| `BGW.Multitype.TwoType.BorelOffspringRows` | `BGW.Multitype.TwoType.LongCycleFactorization.subcriticalRowPMF` |
| `BGW.Multitype.TwoType.JointBridgeLimitCoreAux` | `BGW.Multitype.TwoType.extendTwoCoordinateIncrements`, `ordinaryResidualClockObservation` |
| `BGW.Multitype.TwoType.OrdinaryVervaat` | `BGW.Multitype.TwoType.zeroPadTime`, `zeroPadFun`, `isCadlag_zeroPadFun` |

### Exposed definition

`BGW.Multitype.TwoType.ordinaryResidualClockLaw` loses its `no_expose` attribute, so importing
modules see its body. Its type is unchanged.

### What is supported

- **Names.** The supported interface now also contains these eight declarations, with the policy
  of `1.1.0` (a supported name that is renamed or removed keeps a deprecated alias for at least
  one minor release). `JointBridgeLimitCoreAux` is an `Aux` module: import its declarations
  through `BGW.Multitype.TwoType.JointBridgeLimit`.
- **Bodies.** As in `1.1.0`, the guarantee does not freeze the bodies of exposed definitions; a
  Comparator Challenge that restates them pins this exact release.
- **Generated names are not covered.** The auxiliaries `subcriticalRowPMF._proof_1`,
  `subcriticalRowPMF.congr_simp`, `zeroPadTime._proof_1`, `zeroPadTime._proof_2`,
  `zeroPadTime.eq_1`, `zeroPadFun.eq_1` and `ordinaryResidualClockLaw._proof_1` became public
  with their declarations (all seven were private before). These names depend on the source text
  and may change with any edit.

## 1.1.0 — 2026-12-10

Development-Revision: `f490f6f0490c3d7852bbaa5ca37767346024fbf8`

Minor release. The boundary-map carrier of `BGW.RandomMaps` (`BoundaryMap`, its quotient
observables, the scoop decomposition, the scoop GH class and the exposure carrier) becomes
supported interface: 34 private declarations are now public and 50 definitions are exposed
(`@[expose]`). The purpose is that statements about these objects, such as those of a
Comparator Challenge, can be restated and checked without any private or unexposed declaration
of the library. No public declaration of `1.0.1` is renamed or removed, and none changes its
type. The Lean and Mathlib pins are those of `1.0.1`.

### Formerly private declarations

These 34 declarations were `private` and are now public. Names are relative to `BGW.RandomMaps`.
[`docs/renames/2026-12-10-public-map-api.tsv`](docs/renames/2026-12-10-public-map-api.tsv) maps
each old private constant to the new one, together with nine compiler-generated auxiliaries
(see below).

| `1.0.1` (private) | `1.1.0` (public) |
| --- | --- |
| `boundaryMapSetoid`, `rawBoundaryMapIso_equivalence` | same names |
| `RawBoundaryMap.prevExternal`, `nextExternal`, `scoopFaceFun`, `scoopFaceInvFun` | same names |
| `RawBoundaryMap.isExternal_externalWalk`, `scoopFace_leftInverse`, `scoopFace_rightInverse` | same names |
| `RawBoundaryMap.fillingEquiv`, `fillingEdgePerm`, `fillingVertexPerm`, `rawFilling` | same names |
| `RawBoundaryMap.inFilling_edge_iff`, `inFilling_scoopVertexPerm_iff`, `natCard_fillingDart`, `fillingEdgePerm_involutive`, `fillingEdgePerm_fixedPointFree`, `fillingRotation_connected`, `fillingRotation_genus_zero`, `inFilling_edge_firstDart` | same names |
| `BoundaryMap.perimeter_iso`, `isSimpleBoundary_iso`, `innerVertexCount_iso`, `isTriangulation_iso` | `RawBoundaryMap.perimeter_eq_of_iso`, `isSimpleBoundary_eq_of_iso`, `innerVertexCount_eq_of_iso`, `isTriangulation_eq_of_iso` |
| `scoopSplit_iso` | `RawBoundaryMap.scoopSplit_eq_of_iso` |
| `RawBoundaryMap.contourLabel`, `scoopContour`, `contourDegrees`, `blackToComponent`, `blackToComponent_bijective` | same names |
| `RawBoundaryMap.exteriorMetricSpace` (an `abbrev`), `RawBoundaryMap.exteriorRoot`, `rawScoopGH_eq_of_iso` | same names |

The five renamed lemmas state that an observable takes the same value on rooted-isomorphic raw
maps. They now live in the `RawBoundaryMap` namespace, like the existing
`RawBoundaryMap.scoopTree_eq_of_iso`, and take the first map explicitly (it was implicit).
Since they were private, no deprecated aliases are owed. `RawBoundaryMap.exteriorRoot` is used
only in a proof inside the body of `rawScoopGH`; it had to become public with that body, and
stays unexposed.

### Exposed definitions

These 50 definitions are now `@[expose]`, so that importing modules see their bodies. Their
types are unchanged. Thirteen of them are formerly private definitions from the table above.

- `orbit`, `RotationConnected`.
- `RawBoundaryMapIso`, `boundaryMapSetoid`, `BoundaryMap`, `BoundaryMap.ofRaw`,
  `BoundaryMap.elim`; the quotient observables `BoundaryMap.perimeter`, `IsSimpleBoundary`,
  `innerVertexCount`, `IsTriangulation` and `BoundaryMap.scoopSplit`.
- `RawBoundaryMap.externalWalk`, `prevExternal`, `nextExternal`, `scoopFaceFun`,
  `scoopFaceInvFun`, `scoopFacePerm`, `scoopVertexPerm`, `scoopPerm`, `firstDart`.
- `RawBoundaryMap.InFilling`, `fillingEdges`, `fillingEquiv`, `fillingEdgePerm`,
  `fillingVertexPerm`, `rawFilling`, `filling`, `RawBoundaryMap.scoopSplit`.
- `RawBoundaryMap.contourLabel`, `scoopContour`, `contourDegrees`, `scoopTree`,
  `blackToComponent`, `componentEquiv`, `scoopGraph`.
- `rawScoopGH`, `boundaryScoopGH`.
- `ExposureBoundaryMap.perimeter`, `scoopTree`, `exposedVertexCount`, `totalVertexCount`.
- `criticalExposureGamma`, `criticalExposureXi`, `criticalExposureTreeFactor`,
  `exposureTwoTypeWeights`, `criticalExposureWeight`, `criticalExposureMeasure`,
  `exposureTreeFibreMass`, `exposureCellMass`. These eight are not needed to state the
  boundary-map results; they are exposed so that downstream proofs can unfold them with an
  ordinary import.

### What is supported

- **Names.** From `1.1.0` on, the supported interface contains these 71 declarations (the 34
  formerly private ones and the 50 exposed definitions; 13 are in both lists), although they
  are declared in `Aux` modules. A supported name that is renamed or removed keeps a deprecated
  alias for at least one minor release.
- **Imports.** The module paths of `Aux` modules stay internal. Import these declarations
  through the documented modules: `BGW.RandomMaps.Scoop` (boundary maps, splitting, fillings,
  the scoop tree and graph, `orbit`, `RotationConnected`), `BGW.RandomMaps.ScoopLaw`
  (`rawScoopGH`, `boundaryScoopGH` and their helpers) and
  `BGW.RandomMaps.ScoopBoltzmannTriangulation` (the exposure carrier and measure).
- **Bodies.** The guarantee does not freeze the bodies of exposed definitions: a later minor
  release may change them. A Comparator Challenge that restates them should pin this exact
  release (`v1.1.0`).
- **Generated names are not covered.** Exposing a definition also made the auxiliaries that
  Lean generated for it public: `ExposureBoundaryMap.perimeter.match_1`,
  `RawBoundaryMap.scoopSplit._proof_1`, `RawBoundaryMap.fillingEquiv._proof_1`,
  `RawBoundaryMap.contourDegrees._proof_1`, `rawScoopGH._proof_1`, `rawScoopGH._proof_2`,
  `criticalExposureGamma._proof_1`, `criticalExposureXi._proof_1` and
  `criticalExposureMeasure._proof_1` (all nine were private before). The exposed body of
  `criticalExposureWeight` also uses a new auxiliary, `criticalExposureWeight._proof_1`, for the
  numeral `12`: in `1.0.1` it reused the private `criticalQ._proof_1`, a proof of the same
  proposition (`Nat.AtLeastTwo (11 + 1)`). These names depend on the source text and may change
  with any edit.
- **Declaration order in a Challenge.** `ExposureBoundaryMap.scoopTree`,
  `ExposureBoundaryMap.totalVertexCount` and `criticalExposureWeight` use the matcher
  `ExposureBoundaryMap.perimeter.match_1` generated with `ExposureBoundaryMap.perimeter`. A
  Challenge that restates them must declare `ExposureBoundaryMap.perimeter` first, so that the
  same matcher exists.

### Checks

The development revision passed `python3 scripts/check.py` (Lean 4.35.0 and the pinned
Mathlib): the build of the library and both vendored libraries, the 11 test suppliers and 343
consumers with warnings as errors, `docBlame` and the axiom audit. The library's freeze records
were compared before and after the change: 410 of the 416 are unchanged apart from the version,
and the differences in the other six are explained entry by entry in
[`docs/renames/2026-12-10-certificate.md`](docs/renames/2026-12-10-certificate.md).

## 1.0.1 — 2026-12-03

Development-Revision: `b24c6fd87da74300024b13586403c7e0d02e7fc2`  
Development checkpoint: 159

Documentation fix. The Lean code and the dependency pins are those of `1.0.0`; only the package
version changes.

- The README's table of starting imports and the [formalization report](FORMALIZATION_REPORT.md) said
  that `import BGW` does not load the additive martingale of branching random walks
  (`BGW.BranchingRandomWalk.AdditiveMartingale`), the small-endpoint bridge square sums
  (`BGW.ContinuumTrees.BridgeConvergence.SmallEndpointSquares`) and the standard Brownian excursion
  (`BGW.ContinuumTrees.StandardBrownianExcursion`). It does, as the `1.0.0` entry below and the
  [result index](docs/RESULT_INDEX.md) state. The standard cut tree
  (`BGW.Fragmentation.BrownianCutTree`) remains outside `import BGW`.

## 1.0.0 — 2026-12-02

Development-Revision: `c5b559608be372098f059a59628809c48517b3f3`  
Development checkpoint: 159

Version `1.0.0` is the first release with a stable interface; the
[README](README.md#maintenance-and-releases) states the compatibility policy. Changes since `v0.1.1`:

### Names, imports and packaging

- Gave descriptive names to every declaration, namespace and module that carried an internal
  development label or article code: 2,209 name components and 131 modules, listed in
  [`2026-12-02-api.tsv`](docs/renames/2026-12-02-api.tsv) and
  [`2026-12-02-api-modules.tsv`](docs/renames/2026-12-02-api-modules.tsv). None of these names
  appeared in a public release, so no deprecated aliases are kept. A
  [rename certificate](docs/renames/2026-12-02-certificate.md) checks that the library is otherwise
  unchanged.
- The regular-variation, asymptotic-inverse and random-walk tools left `BGW.StableTrees` for
  `BGW.Analysis.RegularVariation`, `BGW.Analysis.AsymptoticInverse` and `BGW.Probability.RandomWalk`
  (15 November 2026): six modules moved whole, five kept part of their content and import the new
  modules, and 117 public declarations have new names. As announced for versions before `1.0`, no
  aliases are kept. The maps are
  [`2026-11-15-consolidation.tsv`](docs/renames/2026-11-15-consolidation.tsv) and
  [`2026-11-15-consolidation-modules.tsv`](docs/renames/2026-11-15-consolidation-modules.tsv).
- `import BGW` now also loads the additive martingale of branching random walks, the
  small-endpoint bridge square sums and the standard Brownian excursion. The
  [result index](docs/RESULT_INDEX.md) lists every advertised result with the narrowest import
  that provides it.
- The vendored Brownian-motion and Kolmogorov-extension extractions are now libraries of this
  package, so the library can be required by Git URL without path packages.
- Rewrote comments and docstrings for readers, and updated the build and verification tools.

### New results

- Added the index-one stable limit theorem.
- Extended rooted and unrooted GHP geometry with sampled reconstruction, weighted edge
  subdivision, and convergence for contour-coded measured trees.
- Added simply generated bridge and partition laws, noncrossing structures, dissection,
  looptree and lamination limits, and alternating two-type tree laws.
- Extended the local limits, marked conditioning, renewal and time-change tools, and added
  spine and condensation results, growth chains and finite Cayley tree laws. Proposition 6 of
  [Kortchemski 2017](https://arxiv.org/abs/1504.04358) is `BGW.Spine.exists_survivedGeneration_smallBall`.
- Added branching-random-walk and chase–escape interfaces, including fixed-start
  progeny tails for the shared-shift models and stopped-line tools.
- Added planar maps as rotation systems: labelled mobiles with the Bouttier–Di Francesco–Guitter
  and Janson–Stefánsson correspondences, the scoop decomposition of boundary maps and the transport
  of its laws to Janson–Stefánsson looptrees, exposure-Boltzmann triangulations, and Krikun's
  enumeration of triangulations with a simple boundary (`BGW.RandomMaps`).
- Added finite real-tree cuts, Poisson cutting of the Brownian coded tree and cut-distance
  array laws. The cut-tree construction uses sampled measured-tree reconstruction.
- Added small-endpoint bridge square-sum convergence for PMFs and weights, with an
  eventual mean-matching tilt. This covers the square-sum clause of Theorem 3.2(ii) of
  [Kortchemski–Marzouk 2021](https://arxiv.org/abs/2101.01682).
- The bulk square-sum clause of Theorem 3.2(i) of that paper remains outside this formalization.
- Added iid vertex marking including the root, with forgetting, product marginals and
  truncation, and a normalized additive martingale for sibling-dependent reproduction
  of finite positive exponential intensity. The martingale has mean one and converges
  almost surely. Uniform integrability remains deferred.
- Identified the independent three-bridge radial excursion law and transported the
  cut-tree identity to the rooted measured tree coded by `2e`.

See the [formalization report](FORMALIZATION_REPORT.md) for exact declarations and hypotheses.

## v0.1.1

- Public documentation now focuses on installation, mathematical statements and coverage,
  examples, and verification.
- Internal audits, roadmaps, draft contracts, and freeze records are kept in the development
  checkout.
- The Lean library and dependency pins match `v0.1.0`.

## v0.1.0

First release of the full library, including the stable process and excursion theory,
BGW scaling limits, and continuum-tree geometry. See the
[release notes](https://github.com/igor-kortchemski/random-trees-lean/releases/tag/v0.1.0)
and the [coverage index](CLASSICAL_THEORY_COVERAGE.md).

### 8 November 2026 — generic lemmas leave the `BGW.StableTrees` namespace (`a30839d`)

- The 120 public declarations of 25 generic files now live in the namespace of their folder, with no
  compatibility aliases: 23 files of `BGW/Probability/` move from `BGW.StableTrees`,
  `BGW.StableTrees.PathTail` and `BGW.StableTrees.DiscreteHeightApprox` to `BGW.Probability`
  (Doob's L² maximal inequalities, the Poisson-process characterization, convergence in measure,
  tail bounds, measurable reconstruction, independent partial sums, integral limits, the Skorokhod
  representation lift); `BGW/Skorokhod/PathRegularity` and `PathWindowInf` move to `BGW.Skorokhod`.
  The exact map is [docs/renames/2026-11-08-namespaces.tsv](docs/renames/2026-11-08-namespaces.tsv).
- The article consumer (`arXiv-1110.2163v4-BGW-leaves`) was rebuilt in a scratch copy against this
  commit and builds unchanged: its import closure contains none of the changed modules.

### Theorem hypotheses

- Removed unused hypotheses from theorems:
  `Skorokhod.tendsto_map_splitProdWithCont` (`[SeparableSpace E]`),
  `Skorokhod.CompatiblePaths.measure_ext` (`[IsFiniteMeasure Q']`),
  `Skorokhod.isTightMeasureSet_of_cadlagModulus` and `…_eventually` (`[OpensMeasurableSpace (D T E)]`),
  `StableTrees.tendsto_integral_abs_sub_of_massOne` and `tendsto_integral_mul_of_massOne`
  (`[IsProbabilityMeasure P]`), `Skorokhod.DLoc.measure_ext_of_restrict` (`[IsFiniteMeasure Q]`),
  and `MetricMeasure.ghpDistance_self`, `rootedGHPDistance_self`,
  `ghpDistance_eq_zero_of_measured_isometry`, `rootedGHPDistance_eq_zero_of_measured_isometry`
  (`[IsProbabilityMeasure μ]`).
- Kept, with `@[nolint unusedArguments]` and a docstring explaining the domain they fix:
  `LocallyFinite.offspringFieldLaw` (`[IsProbabilityMeasure μ]`: `Measure.infinitePi` is `0` otherwise),
  `MetricMeasure.ghpCosts` and `rootedGHPCosts` (compactness and Borel assumptions; `ghpDistance` and
  `rootedGHPDistance` keep them too). The earlier removal of these assumptions from `ghpCosts`,
  `ghpDistance` and their lemmas is undone: with nonempty carriers, compactness keeps the Hausdorff
  term finite (Mathlib's real `hausdorffDist` is `0` when infinite), and the Borel assumptions make
  the embeddings measurable so that the pushforward measures are meaningful.

### General normings and public API

- **New theorems:** C27, C28 and C29 for any admissible norming sequence (module
  `BGW.StableTrees.NonmonotoneNorming`): `ForestTriple.tendsto_forestTripleLaw_of_attracted`,
  `ForestTriple.tendsto_forestTripleVecLaw_of_attracted`, `TailPair.tendsto_tailPairLaw_of_attracted`,
  `ExactContour.tendsto_exactHeightContourLaw_of_attracted`,
  `ExactContour.tendsto_exactHeightLibContourLaw_of_attracted` (in `BGW.StableTrees`), under
  `IsRealStableAttracted (realOffspringStepLaw μ) θ B` instead of the monotone `StableDomain μ θ B`.
- **New API:** postcomposition of càdlàg paths `BGW.Skorokhod.D.postcomp` with `postcomp_apply`,
  `postcomp_id`, `postcomp_comp`, `continuous_postcomp`, `measurable_postcomp` and
  `D.lipschitzWith_postcomp` (constant `max K 1`: the time part of the J1 cost does not shrink);
  real-factor time–space scaling `timeSpaceScaleSMul`, `timeSpaceScaleSMulC` for normed spaces
  (module `BGW.Skorokhod.ScalingSMul`); scaling on the unrooted GHP quotient `MeasuredGHSpace.scale` with
  its Lipschitz, continuity and measurability lemmas (module `BGW.MetricMeasure.MeasuredScaling`).
- **Moved, full names unchanged:** the basic `DLoc` API (carrier, evaluation σ-algebra, restriction,
  shift, filtrations, passage times) to `BGW.Skorokhod.DLocBasic`, which does not depend on the vendored
  packages (`BGW.Skorokhod.DLoc` re-exports it and keeps the projective-family part);
  `Coding.forgetToGH`, `continuous_forgetToGH`, `tendsto_map_forgetToGH` to
  `BGW.MetricMeasure.RootedUnderlyingGH`; `maxJump_eq_zero_of_continuous` and
  `maxJump_eq_zero_iff_continuous_of_leftLim_le` to `BGW.Skorokhod.Jump`.
- **Tooling:** `scripts/lint_report.py`; a non-blocking CI job running Mathlib's standard linter set and
  `#lint`; `BGWTest/ApiExamples.lean` in the check; a doc-gen4 project in
  [docs/build/](docs/build/README.md).

### 8 November 2026 — second cleanup (`87d240c`)

- Moved to the namespace `BGW.Probability`, module `BGW.Probability.Stieltjes`:
  `stieltjes_restrict_Ioc_congr`, `stieltjes_min_restrict_le`, `stieltjes_min_initial_cdf`,
  `stieltjes_min_total`, `stieltjes_translate_window` (previously in `BGW.StableTrees`).
- `BGW.ContinuumTrees.FiniteTree.exists_vertex_ratio_bound_on_compact` moved from
  `LeafLawConvergenceDeterministic` to `ContourLawConvergence` (same full name).
- New public declarations replacing private copies: `BGW.Skorokhod.integral_freeze_shiftAt`,
  `measurable_lifetimeDensity`, `measurable_lifetimePos`, the leaf-rank lemmas of
  `BGW.ContinuumTrees.LeafMeasure`, `exists_uniform_oscillation_of_isCompact`, the Lipschitz lemmas
  of the path operations of `BGW.Skorokhod.OptionalGaps`, and the general modules
  `BGW.Probability.Completion` and `BGW.Probability.Rounding`.

### 8 November 2026 — first cleanup (`7334c52`)

- One public `BGW.Probability.exists_nnrat_btwn` replaces five private copies.
- `prodWithCont` and `continuous_prodWithCont` moved into `BGW.Skorokhod.ProductPaths`
  (`ProductPathsVector` re-exports them).
- Removed: the module `BGW.StableTrees.TailPairIntegralComparison` with
  `BGW.StableTrees.TailPair.eventually_abs_integral_sub_le_of_reconstruction` (use the a.e. form
  `BGW.StableTrees.PathTail.eventually_abs_integral_sub_le_of_reconstruction_ae`), and the
  aliases `TailPair.firstLongIndex_realForestIncrements` and `TailPair.ladderTime_realForestIncrements`
  (use the now public
  `BGW.StableTrees.PathTail.firstLongIndex_eq` and `BGW.StableTrees.PathTail.ladderTime_eq`).
- Generic helpers moved, with unchanged full names, to `BGW/Probability/` and
  `BGW/Skorokhod/` (`ConvergenceInMeasure`, `TailBounds`, `MeasurableReconstruction`,
  `IntegralLimits`, `SkorokhodRepresentationLift`, `IndependentPartialSums`, `NNReal`,
  `PathRegularity`, `PathWindowInf`).

### 6–8 November 2026 — classical-probability layer

- The Skorokhod space and weak-convergence tools, the stable law and Lévy process, excursion
  theory, the height process, the scaling limits of BGW trees and forests, stable bridges and
  the Vervaat transform, and the transfer to continuum trees: items C1–C39 of
  [CLASSICAL_THEORY_COVERAGE.md](CLASSICAL_THEORY_COVERAGE.md).

### 29 October – 2 November 2026 — foundations

- Finite plane trees, locally finite trees and the BGW law with its branching property,
  extinction, conditioning and Kemperman identities; the GHP metric; real trees coded by
  continuous functions; scalar stable tools (see the
  [formalization report](FORMALIZATION_REPORT.md)).
