import LeanVerify.Transitions
namespace LeanVerify
def lorikeet_spectrum_analyzerSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= lorikeet_spectrum_analyzerMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
