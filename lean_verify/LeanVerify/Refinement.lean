import LeanVerify.Correctness
namespace LeanVerify
def bible_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (bible_aiMint bible_aiInit 2 (2 * bible_aiUnitCostWei)).isSome = true := by decide
example : bible_aiMint { bible_aiInit with locked := 2 } 1 bible_aiUnitCostWei = none := by decide
example : bible_aiAcceptOwner bible_aiInit 0 = none := by decide
end LeanVerify
