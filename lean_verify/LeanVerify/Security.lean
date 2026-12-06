import LeanVerify.Invariants
namespace LeanVerify
theorem lorikeet_spectrum_analyzer_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : lorikeet_spectrum_analyzerMint st amt val = none := by
  simp [lorikeet_spectrum_analyzerMint, hLock]

theorem lorikeet_spectrum_analyzer_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * lorikeet_spectrum_analyzerUnitCostWei) : lorikeet_spectrum_analyzerMint st amt val = none := by
  unfold lorikeet_spectrum_analyzerMint
  simp [Nat.not_le_of_lt hUnder]

theorem lorikeet_spectrum_analyzer_zero_owner_rejected (st : ContractState) :
    lorikeet_spectrum_analyzerAcceptOwner st 0 = none := by
  simp [lorikeet_spectrum_analyzerAcceptOwner]
end LeanVerify
