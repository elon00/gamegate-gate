import LeanVerify.Invariants
namespace LeanVerify
theorem gamegate_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : gamegate_gateMint st amt val = none := by
  simp [gamegate_gateMint, hLock]

theorem gamegate_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * gamegate_gateUnitCostWei) : gamegate_gateMint st amt val = none := by
  unfold gamegate_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem gamegate_gate_zero_owner_rejected (st : ContractState) :
    gamegate_gateAcceptOwner st 0 = none := by
  simp [gamegate_gateAcceptOwner]
end LeanVerify
