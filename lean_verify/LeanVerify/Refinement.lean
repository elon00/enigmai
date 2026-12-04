import LeanVerify.Correctness
namespace LeanVerify
def enigmaiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (enigmaiMint enigmaiInit 2 (2 * enigmaiUnitCostWei)).isSome = true := by decide
example : enigmaiMint { enigmaiInit with locked := 2 } 1 enigmaiUnitCostWei = none := by decide
example : enigmaiAcceptOwner enigmaiInit 0 = none := by decide
end LeanVerify
