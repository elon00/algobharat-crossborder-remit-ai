import LeanVerify.Correctness
namespace LeanVerify
def algobharat_crossborder_remit_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (algobharat_crossborder_remit_aiMint algobharat_crossborder_remit_aiInit 2 (2 * algobharat_crossborder_remit_aiUnitCostWei)).isSome = true := by decide
example : algobharat_crossborder_remit_aiMint { algobharat_crossborder_remit_aiInit with locked := 2 } 1 algobharat_crossborder_remit_aiUnitCostWei = none := by decide
example : algobharat_crossborder_remit_aiAcceptOwner algobharat_crossborder_remit_aiInit 0 = none := by decide
end LeanVerify
