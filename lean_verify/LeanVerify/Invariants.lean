import LeanVerify.Transitions
namespace LeanVerify
def rtgsclear_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= rtgsclear_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
