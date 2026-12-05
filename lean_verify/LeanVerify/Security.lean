import LeanVerify.Invariants
namespace LeanVerify
theorem algobharat_crossborder_remit_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : algobharat_crossborder_remit_aiMint st amt val = none := by
  simp [algobharat_crossborder_remit_aiMint, hLock]

theorem algobharat_crossborder_remit_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * algobharat_crossborder_remit_aiUnitCostWei) : algobharat_crossborder_remit_aiMint st amt val = none := by
  unfold algobharat_crossborder_remit_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem algobharat_crossborder_remit_ai_zero_owner_rejected (st : ContractState) :
    algobharat_crossborder_remit_aiAcceptOwner st 0 = none := by
  simp [algobharat_crossborder_remit_aiAcceptOwner]
end LeanVerify
