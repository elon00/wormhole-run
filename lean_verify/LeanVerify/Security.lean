import LeanVerify.Invariants
namespace LeanVerify
theorem wormhole_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : wormhole_runMint st amt val = none := by
  simp [wormhole_runMint, hLock]

theorem wormhole_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * wormhole_runUnitCostWei) : wormhole_runMint st amt val = none := by
  unfold wormhole_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem wormhole_run_zero_owner_rejected (st : ContractState) :
    wormhole_runAcceptOwner st 0 = none := by
  simp [wormhole_runAcceptOwner]
end LeanVerify
