import LeanVerify.Invariants
namespace LeanVerify
theorem bible_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : bible_aiMint st amt val = none := by
  simp [bible_aiMint, hLock]

theorem bible_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * bible_aiUnitCostWei) : bible_aiMint st amt val = none := by
  unfold bible_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem bible_ai_zero_owner_rejected (st : ContractState) :
    bible_aiAcceptOwner st 0 = none := by
  simp [bible_aiAcceptOwner]
end LeanVerify
