module
import Solution
public meta import Lean.Util.CollectAxioms
public meta import Lean.Elab.Command

#print axioms Kalton.stable_embedding
#print axioms Kalton.sharp_distortion

-- Check every declaration of the project, including private ones, and everything it uses down
-- to Lean core. The modules are loaded afresh because an import hides private declarations.
open Lean in
run_cmd do
  let env ← importModules #[{module := `Solution}] {}
  let allowed := #[``propext, ``Classical.choice, ``Quot.sound]
  let mut todo : Array Name := #[]
  for modName in env.header.moduleNames, data in env.header.moduleData do
    if modName == `Solution || (`Kalton).isPrefixOf modName then
      todo := todo ++ data.constNames
  let checked := todo.size
  unless checked > 0 do throwError "No proof declarations found"
  let mut seen : Std.HashSet Name := {}
  while !todo.isEmpty do
    let name := todo.back!
    todo := todo.pop
    if seen.contains name then continue
    seen := seen.insert name
    let some info := env.find? name | throwError "Missing declaration {name}"
    if let .axiomInfo _ := info then
      unless allowed.contains name do throwError "Unexpected axiom {name}"
    todo := todo ++ info.type.getUsedConstants
    if let some value := info.value? (allowOpaque := true) then
      todo := todo ++ value.getUsedConstants
    if let .inductInfo ind := info then todo := todo ++ ind.ctors.toArray
  logInfo m!"Checked axiom dependencies of {checked} declarations"
