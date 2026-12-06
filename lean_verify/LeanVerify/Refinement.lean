import LeanVerify.Correctness
namespace LeanVerify
def rtgsclear_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (rtgsclear_runMint rtgsclear_runInit 2 (2 * rtgsclear_runUnitCostWei)).isSome = true := by decide
example : rtgsclear_runMint { rtgsclear_runInit with locked := 2 } 1 rtgsclear_runUnitCostWei = none := by decide
example : rtgsclear_runAcceptOwner rtgsclear_runInit 0 = none := by decide
end LeanVerify
