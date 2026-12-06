import LeanVerify.Invariants
namespace LeanVerify
theorem rtgsclear_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : rtgsclear_runMint st amt val = none := by
  simp [rtgsclear_runMint, hLock]

theorem rtgsclear_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * rtgsclear_runUnitCostWei) : rtgsclear_runMint st amt val = none := by
  unfold rtgsclear_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem rtgsclear_run_zero_owner_rejected (st : ContractState) :
    rtgsclear_runAcceptOwner st 0 = none := by
  simp [rtgsclear_runAcceptOwner]
end LeanVerify
