import LeanVerify.Transitions
namespace LeanVerify
def liftxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= liftxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
