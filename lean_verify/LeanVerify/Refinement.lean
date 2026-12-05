import LeanVerify.Correctness
namespace LeanVerify
def zkpodInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (zkpodMint zkpodInit 2 (2 * zkpodUnitCostWei)).isSome = true := by decide
example : zkpodMint { zkpodInit with locked := 2 } 1 zkpodUnitCostWei = none := by decide
example : zkpodAcceptOwner zkpodInit 0 = none := by decide
end LeanVerify
