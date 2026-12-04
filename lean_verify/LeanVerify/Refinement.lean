import LeanVerify.Correctness
namespace LeanVerify
def liftxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (liftxMint liftxInit 2 (2 * liftxUnitCostWei)).isSome = true := by decide
example : liftxMint { liftxInit with locked := 2 } 1 liftxUnitCostWei = none := by decide
example : liftxAcceptOwner liftxInit 0 = none := by decide
end LeanVerify
