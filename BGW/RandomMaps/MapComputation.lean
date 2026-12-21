/-
Copyright (c) 2026 Igor Kortchemski. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Igor Kortchemski
-/
module

public import BGW.RandomMaps.LabelledMobile
import all BGW.RandomMaps.LabelledMobileAuxBase
import all BGW.RandomMaps.LabelledMobileAuxContour
import all BGW.RandomMaps.LabelledMobileAuxBridgeLaw
import all BGW.RandomMaps.LabelledMobile

/-! Computation rules for the rooted map quotients and the BDG/JS sampling law. -/

public section

set_option autoImplicit false

open BGW.PlaneTree ProbabilityTheory
open scoped NNReal ENNReal BigOperators

namespace BGW.RandomMaps

/-- Leaves have mobile weight one. -/
@[simp] theorem mobileTheta_zero (q : ℕ → ℝ≥0) : mobileTheta q 0 = 1 := by rfl

/-- At positive degree the mobile weight includes the local bridge count. -/
@[simp] theorem mobileTheta_succ (q : ℕ → ℝ≥0) (k : ℕ) :
    mobileTheta q (k + 1) = Nat.choose (2 * (k + 1) - 1) k * q (k + 1) := by rfl

/-- The outdegree at an address is the root degree of the subtree there. -/
theorem outdegree_eq_rootDegree {t : PlaneTree} (u : t.Vertex) :
    outdegree u = (subtree u).rootDegree := by rfl

namespace OrientedRootedBipartiteMap

/-- Every oriented rooted map has a raw representative. -/
theorem ofRaw_surjective {m : ℕ} : Function.Surjective (@ofRaw m) :=
  fun M => Quotient.exists_rep M

/-- Prove a property of a rooted map on a raw representative. -/
@[elab_as_elim] theorem inductionOn {m : ℕ} {P : OrientedRootedBipartiteMap m → Prop}
    (M : OrientedRootedBipartiteMap m) (h : ∀ R, P (ofRaw R)) : P M := by
  obtain ⟨R, rfl⟩ := ofRaw_surjective M
  exact h R

end OrientedRootedBipartiteMap

/-- Forgetting the point computes on raw representatives. -/
@[simp] theorem forgetPoint_ofRaw {m : ℕ} (R : RawOrientedPointedMap m) :
    forgetPoint (OrientedRootedPointedBipartiteMap.ofRaw R) =
      OrientedRootedBipartiteMap.ofRaw R.forgetPoint := by rfl

/-- Forgetting a raw point keeps the rotation system. -/
@[simp] theorem RawOrientedPointedMap.forgetPoint_rotation {m : ℕ}
    (R : RawOrientedPointedMap m) : R.forgetPoint.rotation = R.rotation := by rfl

/-- The raw forgetful map retains the root dart. -/
@[simp] theorem RawOrientedPointedMap.forgetPoint_rootDart {m : ℕ}
    (R : RawOrientedPointedMap m) : R.forgetPoint.rootDart = R.rootDart := by rfl

/-- The signed equivalence evaluates to the forward BDG/JS map. -/
theorem bdgjs_orientedEquiv_apply {n K : ℕ} (hn : 2 ≤ n) (x : OrientedLabelledMobileCell n K) :
    bdgjs_orientedEquiv hn x = bdgjsMap hn x.1 x.2 := by rfl

/-- A raw oriented rooted map has one vertex per vertex orbit. -/
@[simp] theorem unpointedVertexCount_ofRaw {m : ℕ} (R : RawOrientedRootedMap m) :
    unpointedVertexCount (OrientedRootedBipartiteMap.ofRaw R) =
      Nat.card (OrbitClass R.rotation.vertex) := by rfl

/-- A raw oriented pointed map has one vertex per vertex orbit. -/
@[simp] theorem orientedVertexCount_ofRaw {m : ℕ} (R : RawOrientedPointedMap m) :
    orientedVertexCount (OrientedRootedPointedBipartiteMap.ofRaw R) =
      Nat.card (OrbitClass R.rotation.vertex) := by rfl

/-- The Boltzmann weight on a raw rooted map is the product over the face orbits. -/
theorem orientedRootedMapWeight_ofRaw {m : ℕ} (q : ℕ → ℝ≥0) (R : RawOrientedRootedMap m)
    [inst : Fintype (OrbitClass (facePerm R.rotation))] :
    orientedRootedMapWeight q (OrientedRootedBipartiteMap.ofRaw R) =
      ∏ f : OrbitClass (facePerm R.rotation), q (faceDegree f / 2) := by
  classical
  change rawFaceWeight q R.rotation = _
  unfold rawFaceWeight
  have he : Fintype.ofFinite (OrbitClass (facePerm R.rotation)) = inst := Subsingleton.elim _ _
  exact congrArg (fun i : Fintype (OrbitClass (facePerm R.rotation)) =>
    @Finset.univ _ i |>.prod (fun f => q (faceDegree f / 2))) he

/-- Forgetting the point preserves the Boltzmann weight. -/
theorem pointedMapWeight_eq_forgetPoint {n K : ℕ} (q : ℕ → ℝ≥0)
    (M : OrientedPointedMapCell n K) :
    pointedMapWeight q M = orientedRootedMapWeight q (forgetPoint M.val) :=
  pointedMapWeight_forgetPoint q M

open scoped MobileShapeCell BridgeChoices

/-- Sampling the shape with local bridges and a sign has the original shape marginal. -/
theorem shapeBridgeSignLaw_map_tree {n K : ℕ} (q : ℕ → ℝ≥0)
    (h : 0 < ∑ s : MobileShapeCell n K,
      (s.val.weight (fun k => (mobileTheta q k : ℝ≥0∞))).toNNReal) :
    (shapeBridgeSignLaw q h).map (fun x => x.1.val.tree) =
      (BGW.Probability.weightedFinitePMFNNReal (fun s : MobileShapeCell n K =>
        (s.val.weight (fun k => (mobileTheta q k : ℝ≥0∞))).toNNReal) h).map Subtype.val := by
  unfold shapeBridgeSignLaw
  rw [PMF.map_bind]
  congr 1
  funext s
  rw [PMF.map_bind]
  simp_rw [PMF.map_comp]
  have hc (b : BridgeChoices s.val) :
      (fun x : OrientedLabelledMobileCell n K => x.1.val.tree) ∘
        (fun ε => bdgjsShapeBridgeSign ⟨s, b, ε⟩) = Function.const Bool s.val := by rfl
  simp_rw [hc, PMF.map_const]
  exact PMF.bind_const _ _

/-- Two vertex orbits are adjacent in the map when a dart leaves the first for the second. -/
theorem mapAdj_iff {m : ℕ} (R : BDGJSRotationSystem m) (v w : OrbitClass R.vertex) :
    mapAdj R v w ↔ ∃ d, orbit R.vertex d = v ∧ orbit R.vertex (R.edge d) = w := Iff.rfl

/-- Adjacency in the graph of a map: a dart leaves the first vertex orbit for the second. -/
@[simp] theorem mapSimpleGraph_adj {m : ℕ} (R : BDGJSRotationSystem m) (v w : OrbitClass R.vertex) :
    (mapSimpleGraph R).Adj v w ↔ ∃ d, orbit R.vertex d = v ∧ orbit R.vertex (R.edge d) = w :=
  Iff.rfl

/-- The shifted label moves the minimum label to one. -/
theorem shiftedLabel_eq (L : WellLabelledPlaneTree) (u : L.tree.Vertex) :
    shiftedLabel L u = L.label u + 1 - minLabel L := by
  unfold shiftedLabel
  rfl

/-- Shifting does not change label differences. -/
@[simp] theorem shiftedLabel_sub (L : WellLabelledPlaneTree) (u v : L.tree.Vertex) :
    shiftedLabel L u - shiftedLabel L v = L.label u - L.label v := by
  rw [shiftedLabel_eq, shiftedLabel_eq]
  ring

open scoped LabelledMobileCell ShapeBridgeSignCell

/-- The probability of a decoded shape, bridge family and sign is the
shape probability times the reciprocal bridge-family count and one half. -/
theorem shapeBridgeSignLaw_map_localBridges_apply {n K : ℕ} (q : ℕ → ℝ≥0)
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
        (Nat.card (BridgeChoices y.1.val) : ℝ≥0∞)⁻¹ * (2 : ℝ≥0∞)⁻¹ := by
  classical
  let e := bridgeSignEquiv n K
  change ((shapeBridgeSignLaw q h).map e.symm) y = _
  rw [PMF.map_apply, tsum_eq_single (e y)]
  · rw [e.symm_apply_apply, ite_eq_left rfl, (bdgjs_shapeBridgeSign_law q h).2]
    have hw : labelledMobileWeight q (e y).1 =
        (y.1.val.weight (fun k => (mobileTheta q k : ℝ≥0∞))).toNNReal /
          (Nat.card (BridgeChoices y.1.val) : ℝ≥0) := by
      unfold labelledMobileWeight
      change _ / (∏ u : y.1.val.Vertex,
        (Nat.card (LabelBridge (outdegree u)) : ℝ≥0)) = _
      rw [← card_BridgeChoices_product]
      rfl
    unfold BGW.Probability.weightedFinitePMFNNReal
    rw [BGW.Probability.weightedFinitePMF_apply, BGW.Probability.weightedFinitePMF_apply,
      ← ENNReal.ofNNReal_finsetSum, ← ENNReal.ofNNReal_finsetSum,
      bdgjs_sum_labelledMobileWeight]
    dsimp only
    rw [hw]
    rw [ENNReal.coe_div, ENNReal.coe_mul, ENNReal.coe_ofNat]
    simp only [ENNReal.div_eq_inv_mul, ENNReal.coe_natCast]
    rw [ENNReal.mul_inv (Or.inl (by norm_num)) (Or.inl (by simp))]
    ac_rfl
    exact_mod_cast (Nat.card_pos (α := BridgeChoices y.1.val)).ne'
  · intro x hx
    exact ite_eq_right (fun he => hx (by
      have hh := congrArg e he
      simpa only [e.apply_symm_apply] using hh.symm))

end BGW.RandomMaps
