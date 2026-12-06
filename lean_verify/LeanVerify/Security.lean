import LeanVerify.Invariants
namespace LeanVerify
theorem paypos_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : paypos_gateMint st amt val = none := by
  simp [paypos_gateMint, hLock]

theorem paypos_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * paypos_gateUnitCostWei) : paypos_gateMint st amt val = none := by
  unfold paypos_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem paypos_gate_zero_owner_rejected (st : ContractState) :
    paypos_gateAcceptOwner st 0 = none := by
  simp [paypos_gateAcceptOwner]
end LeanVerify
