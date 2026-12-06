import LeanVerify.Correctness
namespace LeanVerify
def lorikeet_spectrum_analyzerInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (lorikeet_spectrum_analyzerMint lorikeet_spectrum_analyzerInit 2 (2 * lorikeet_spectrum_analyzerUnitCostWei)).isSome = true := by decide
example : lorikeet_spectrum_analyzerMint { lorikeet_spectrum_analyzerInit with locked := 2 } 1 lorikeet_spectrum_analyzerUnitCostWei = none := by decide
example : lorikeet_spectrum_analyzerAcceptOwner lorikeet_spectrum_analyzerInit 0 = none := by decide
end LeanVerify
