import LeanVerify.Invariants
namespace LeanVerify
theorem hybridx_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : hybridx_lensMint st amt val = none := by
  simp [hybridx_lensMint, hLock]

theorem hybridx_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * hybridx_lensUnitCostWei) : hybridx_lensMint st amt val = none := by
  unfold hybridx_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem hybridx_lens_zero_owner_rejected (st : ContractState) :
    hybridx_lensAcceptOwner st 0 = none := by
  simp [hybridx_lensAcceptOwner]
end LeanVerify
