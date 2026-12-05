import LeanVerify.Correctness
namespace LeanVerify
def stanzaInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (stanzaMint stanzaInit 2 (2 * stanzaUnitCostWei)).isSome = true := by decide
example : stanzaMint { stanzaInit with locked := 2 } 1 stanzaUnitCostWei = none := by decide
example : stanzaAcceptOwner stanzaInit 0 = none := by decide
end LeanVerify
