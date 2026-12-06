import LeanVerify.State
namespace LeanVerify
def valkyrie_ejection_arbiterMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * valkyrie_ejection_arbiterUnitCostWei then none
  else if st.totalSupply + amount > valkyrie_ejection_arbiterMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def valkyrie_ejection_arbiterAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
