import LeanVerify.Invariants
namespace LeanVerify
theorem spatialx_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : spatialx_lensMint st amt val = none := by
  simp [spatialx_lensMint, hLock]

theorem spatialx_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * spatialx_lensUnitCostWei) : spatialx_lensMint st amt val = none := by
  unfold spatialx_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem spatialx_lens_zero_owner_rejected (st : ContractState) :
    spatialx_lensAcceptOwner st 0 = none := by
  simp [spatialx_lensAcceptOwner]
end LeanVerify
