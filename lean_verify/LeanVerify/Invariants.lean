import LeanVerify.Transitions
namespace LeanVerify
def shoutxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= shoutxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
