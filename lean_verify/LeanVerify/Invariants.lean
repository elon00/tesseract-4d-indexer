import LeanVerify.Transitions
namespace LeanVerify
def tesseract_4d_indexerSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= tesseract_4d_indexerMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
