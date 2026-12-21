/-
Copyright (c) 2026 Igor Kortchemski. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Igor Kortchemski
-/
module

import BGW.RandomMaps.MapComputation

/-!
# Ordinary-import checks for the map computation lemmas

Each example closes, from an ordinary import, a goal that needs a lemma of
`BGW.RandomMaps.MapComputation` and whose bodies are opaque from outside.
-/

namespace BGWTest.MapComputationNarrow

open BGW BGW.PlaneTree
open BGW.RandomMaps
open scoped NNReal ENNReal MobileShapeCell BridgeChoices

example (q : ℕ → ℝ≥0) : mobileTheta q 0 = 1 := by simp

example (q : ℕ → ℝ≥0) (k : ℕ) :
    mobileTheta q (k + 1) = Nat.choose (2 * (k + 1) - 1) k * q (k + 1) := by simp

example {m : ℕ} (M : OrientedRootedBipartiteMap m) :
    ∃ R : RawOrientedRootedMap m, M = OrientedRootedBipartiteMap.ofRaw R := by
  induction M using OrientedRootedBipartiteMap.inductionOn with
  | h R => exact ⟨R, rfl⟩

example {m : ℕ} (R : RawOrientedPointedMap m) :
    forgetPoint (OrientedRootedPointedBipartiteMap.ofRaw R) =
      OrientedRootedBipartiteMap.ofRaw R.forgetPoint := by simp

example {m : ℕ} (R : RawOrientedRootedMap m) :
    unpointedVertexCount (OrientedRootedBipartiteMap.ofRaw R) =
      Nat.card (OrbitClass R.rotation.vertex) := by simp

example {m : ℕ} (q : ℕ → ℝ≥0) (R : RawOrientedRootedMap m)
    [Fintype (OrbitClass (facePerm R.rotation))] :
    orientedRootedMapWeight q (OrientedRootedBipartiteMap.ofRaw R) =
      ∏ f : OrbitClass (facePerm R.rotation), q (faceDegree f / 2) :=
  orientedRootedMapWeight_ofRaw q R

example {n K : ℕ} (q : ℕ → ℝ≥0)
    (h : 0 < ∑ s : MobileShapeCell n K,
      (s.val.weight (fun k => (mobileTheta q k : ℝ≥0∞))).toNNReal) :
    (shapeBridgeSignLaw q h).map (fun x => x.1.val.tree) =
      (BGW.Probability.weightedFinitePMFNNReal (fun s : MobileShapeCell n K =>
        (s.val.weight (fun k => (mobileTheta q k : ℝ≥0∞))).toNNReal) h).map Subtype.val :=
  shapeBridgeSignLaw_map_tree q h

example {m : ℕ} (R : BDGJSRotationSystem m) (d : Fin (2 * m)) :
    (mapSimpleGraph R).Adj (orbit R.vertex d) (orbit R.vertex (R.edge d)) ↔
      ∃ e, orbit R.vertex e = orbit R.vertex d ∧
        orbit R.vertex (R.edge e) = orbit R.vertex (R.edge d) := by
  simp only [mapSimpleGraph_adj]

example (L : WellLabelledPlaneTree) (u v : L.tree.Vertex) :
    shiftedLabel L u - shiftedLabel L v = L.label u - L.label v :=
  shiftedLabel_sub L u v

open scoped ShapeBridgeSignCell

example {n K : ℕ} (q : ℕ → ℝ≥0)
    (h : 0 < ∑ s : MobileShapeCell n K,
      (s.val.weight (fun k => (mobileTheta q k : ℝ≥0∞))).toNNReal)
    (y : ShapeBridgeSignCell n K) :
    (shapeBridgeSignLaw q h).map
      (fun x : OrientedLabelledMobileCell n K =>
        (⟨⟨x.1.val.tree, x.1.property⟩, labelBridgeAt x.1.val, x.2⟩ :
          ShapeBridgeSignCell n K)) y =
      BGW.Probability.weightedFinitePMFNNReal
        (fun s : MobileShapeCell n K =>
          (s.val.weight (fun k => (mobileTheta q k : ℝ≥0∞))).toNNReal) h y.1 *
        (Nat.card (BridgeChoices y.1.val) : ℝ≥0∞)⁻¹ * (2 : ℝ≥0∞)⁻¹ :=
  shapeBridgeSignLaw_map_localBridges_apply q h y

end BGWTest.MapComputationNarrow
