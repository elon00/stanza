import LeanVerify.Invariants
namespace LeanVerify
theorem stanza_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : stanzaMint st amt val = none := by
  simp [stanzaMint, hLock]

theorem stanza_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * stanzaUnitCostWei) : stanzaMint st amt val = none := by
  unfold stanzaMint
  simp [Nat.not_le_of_lt hUnder]

theorem stanza_zero_owner_rejected (st : ContractState) :
    stanzaAcceptOwner st 0 = none := by
  simp [stanzaAcceptOwner]
end LeanVerify
