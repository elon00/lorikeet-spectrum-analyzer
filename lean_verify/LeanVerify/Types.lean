-- Grounded in lorikeet-spectrum-analyzer (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def lorikeet_spectrum_analyzerUnitCostWei : Nat := 100000
def lorikeet_spectrum_analyzerMaxCap : Nat := 10000
def lorikeet_spectrum_analyzerDecimals : Nat := 18
inductive LorikeetSpectrumAnalyzerErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
