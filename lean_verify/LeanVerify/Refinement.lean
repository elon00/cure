import LeanVerify.Correctness
namespace LeanVerify
def cureInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (cureMint cureInit 2 (2 * cureUnitCostWei)).isSome = true := by decide
example : cureMint { cureInit with locked := 2 } 1 cureUnitCostWei = none := by decide
example : cureAcceptOwner cureInit 0 = none := by decide
end LeanVerify
