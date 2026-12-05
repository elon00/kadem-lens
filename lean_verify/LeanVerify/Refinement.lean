import LeanVerify.Correctness
namespace LeanVerify
def kadem_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (kadem_lensMint kadem_lensInit 2 (2 * kadem_lensUnitCostWei)).isSome = true := by decide
example : kadem_lensMint { kadem_lensInit with locked := 2 } 1 kadem_lensUnitCostWei = none := by decide
example : kadem_lensAcceptOwner kadem_lensInit 0 = none := by decide
end LeanVerify
