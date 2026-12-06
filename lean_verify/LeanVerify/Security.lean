import LeanVerify.Invariants
namespace LeanVerify
theorem circus_harrier_prober_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : circus_harrier_proberMint st amt val = none := by
  simp [circus_harrier_proberMint, hLock]

theorem circus_harrier_prober_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * circus_harrier_proberUnitCostWei) : circus_harrier_proberMint st amt val = none := by
  unfold circus_harrier_proberMint
  simp [Nat.not_le_of_lt hUnder]

theorem circus_harrier_prober_zero_owner_rejected (st : ContractState) :
    circus_harrier_proberAcceptOwner st 0 = none := by
  simp [circus_harrier_proberAcceptOwner]
end LeanVerify
