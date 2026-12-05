import LeanVerify.Invariants
namespace LeanVerify
theorem shoutx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : shoutxMint st amt val = none := by
  simp [shoutxMint, hLock]

theorem shoutx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * shoutxUnitCostWei) : shoutxMint st amt val = none := by
  unfold shoutxMint
  simp [Nat.not_le_of_lt hUnder]

theorem shoutx_zero_owner_rejected (st : ContractState) :
    shoutxAcceptOwner st 0 = none := by
  simp [shoutxAcceptOwner]
end LeanVerify
