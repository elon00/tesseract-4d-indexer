-- Grounded in tesseract-4d-indexer (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def tesseract_4d_indexerUnitCostWei : Nat := 100000
def tesseract_4d_indexerMaxCap : Nat := 10000
def tesseract_4d_indexerDecimals : Nat := 18
inductive Tesseract4DIndexerErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
