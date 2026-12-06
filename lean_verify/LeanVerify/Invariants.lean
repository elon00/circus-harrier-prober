import LeanVerify.Transitions
namespace LeanVerify
def circus_harrier_proberSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= circus_harrier_proberMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
