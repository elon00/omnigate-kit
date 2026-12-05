import LeanVerify.Correctness
namespace LeanVerify
def omnigate_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (omnigate_kitMint omnigate_kitInit 2 (2 * omnigate_kitUnitCostWei)).isSome = true := by decide
example : omnigate_kitMint { omnigate_kitInit with locked := 2 } 1 omnigate_kitUnitCostWei = none := by decide
example : omnigate_kitAcceptOwner omnigate_kitInit 0 = none := by decide
end LeanVerify
