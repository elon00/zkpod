import LeanVerify.Invariants
namespace LeanVerify
theorem zkpod_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : zkpodMint st amt val = none := by
  simp [zkpodMint, hLock]

theorem zkpod_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * zkpodUnitCostWei) : zkpodMint st amt val = none := by
  unfold zkpodMint
  simp [Nat.not_le_of_lt hUnder]

theorem zkpod_zero_owner_rejected (st : ContractState) :
    zkpodAcceptOwner st 0 = none := by
  simp [zkpodAcceptOwner]
end LeanVerify
