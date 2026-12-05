import LeanVerify.Transitions
namespace LeanVerify
def omnigate_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= omnigate_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
