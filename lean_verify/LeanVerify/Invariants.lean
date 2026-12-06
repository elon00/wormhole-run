import LeanVerify.Transitions
namespace LeanVerify
def wormhole_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= wormhole_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
