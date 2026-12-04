import LeanVerify.Correctness
namespace LeanVerify
def shoutxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (shoutxMint shoutxInit 2 (2 * shoutxUnitCostWei)).isSome = true := by decide
example : shoutxMint { shoutxInit with locked := 2 } 1 shoutxUnitCostWei = none := by decide
example : shoutxAcceptOwner shoutxInit 0 = none := by decide
end LeanVerify
