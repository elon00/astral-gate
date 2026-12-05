import LeanVerify.Invariants
namespace LeanVerify
theorem astral_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : astral_gateMint st amt val = none := by
  simp [astral_gateMint, hLock]

theorem astral_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * astral_gateUnitCostWei) : astral_gateMint st amt val = none := by
  unfold astral_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem astral_gate_zero_owner_rejected (st : ContractState) :
    astral_gateAcceptOwner st 0 = none := by
  simp [astral_gateAcceptOwner]
end LeanVerify
