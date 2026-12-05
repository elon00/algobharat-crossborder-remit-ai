import LeanVerify.Transitions
namespace LeanVerify
def algobharat_crossborder_remit_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= algobharat_crossborder_remit_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
