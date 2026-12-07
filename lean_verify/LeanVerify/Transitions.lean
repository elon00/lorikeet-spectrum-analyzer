import LeanVerify.State
namespace LeanVerify
def lorikeet_spectrum_analyzerMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * lorikeet_spectrum_analyzerUnitCostWei then none
  else if st.totalSupply + amount > lorikeet_spectrum_analyzerMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def lorikeet_spectrum_analyzerAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
