import BGW.RandomMaps.MapComputation
open Lean Elab Command

/-- Print every private constant occurring in the type of a new theorem of `MapComputation`. -/
elab "#closure_probe" : command => do
  let names : List Name := [
    `BGW.RandomMaps.mobileTheta_zero, `BGW.RandomMaps.mobileTheta_succ,
    `BGW.RandomMaps.outdegree_eq_rootDegree,
    `BGW.RandomMaps.OrientedRootedBipartiteMap.ofRaw_surjective,
    `BGW.RandomMaps.OrientedRootedBipartiteMap.inductionOn,
    `BGW.RandomMaps.forgetPoint_ofRaw,
    `BGW.RandomMaps.RawOrientedPointedMap.forgetPoint_rotation,
    `BGW.RandomMaps.RawOrientedPointedMap.forgetPoint_rootDart,
    `BGW.RandomMaps.bdgjs_orientedEquiv_apply,
    `BGW.RandomMaps.unpointedVertexCount_ofRaw,
    `BGW.RandomMaps.orientedVertexCount_ofRaw,
    `BGW.RandomMaps.orientedRootedMapWeight_ofRaw,
    `BGW.RandomMaps.pointedMapWeight_eq_forgetPoint,
    `BGW.RandomMaps.shapeBridgeSignLaw_map_tree,
    `BGW.RandomMaps.mapAdj_iff, `BGW.RandomMaps.mapSimpleGraph_adj,
    `BGW.RandomMaps.shiftedLabel_eq, `BGW.RandomMaps.shiftedLabel_sub,
    `BGW.RandomMaps.shapeBridgeSignLaw_map_localBridges_apply]
  let env ← getEnv
  let mut bad : Nat := 0
  for n in names do
    let some ci := env.find? n | throwError "missing {n}"
    for c in ci.type.getUsedConstants do
      if isPrivateName c then
        logInfo m!"PRIVATE in type of {n}: {c}"
        bad := bad + 1
  logInfo m!"checked {names.length} theorems; private constants in types: {bad}"

#closure_probe
