import LeanVerify.Invariants
namespace LeanVerify
theorem flashq_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : flashq_gateMint st amt val = none := by
  simp [flashq_gateMint, hLock]

theorem flashq_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * flashq_gateUnitCostWei) : flashq_gateMint st amt val = none := by
  unfold flashq_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem flashq_gate_zero_owner_rejected (st : ContractState) :
    flashq_gateAcceptOwner st 0 = none := by
  simp [flashq_gateAcceptOwner]
end LeanVerify
