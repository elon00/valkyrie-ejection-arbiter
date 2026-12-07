import LeanVerify.Transitions
namespace LeanVerify
def valkyrie_ejection_arbiterSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= valkyrie_ejection_arbiterMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
