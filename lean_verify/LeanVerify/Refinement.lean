import LeanVerify.Correctness
namespace LeanVerify
def valkyrie_ejection_arbiterInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (valkyrie_ejection_arbiterMint valkyrie_ejection_arbiterInit 2 (2 * valkyrie_ejection_arbiterUnitCostWei)).isSome = true := by decide
example : valkyrie_ejection_arbiterMint { valkyrie_ejection_arbiterInit with locked := 2 } 1 valkyrie_ejection_arbiterUnitCostWei = none := by decide
example : valkyrie_ejection_arbiterAcceptOwner valkyrie_ejection_arbiterInit 0 = none := by decide
end LeanVerify
