import LeanVerify.Invariants
namespace LeanVerify
theorem valkyrie_ejection_arbiter_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : valkyrie_ejection_arbiterMint st amt val = none := by
  simp [valkyrie_ejection_arbiterMint, hLock]

theorem valkyrie_ejection_arbiter_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * valkyrie_ejection_arbiterUnitCostWei) : valkyrie_ejection_arbiterMint st amt val = none := by
  unfold valkyrie_ejection_arbiterMint
  simp [Nat.not_le_of_lt hUnder]

theorem valkyrie_ejection_arbiter_zero_owner_rejected (st : ContractState) :
    valkyrie_ejection_arbiterAcceptOwner st 0 = none := by
  simp [valkyrie_ejection_arbiterAcceptOwner]
end LeanVerify
