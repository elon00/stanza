import LeanVerify.Transitions
namespace LeanVerify
def stanzaSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= stanzaMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
