import LeanVerify.Correctness
namespace LeanVerify
def tesseract_4d_indexerInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (tesseract_4d_indexerMint tesseract_4d_indexerInit 2 (2 * tesseract_4d_indexerUnitCostWei)).isSome = true := by decide
example : tesseract_4d_indexerMint { tesseract_4d_indexerInit with locked := 2 } 1 tesseract_4d_indexerUnitCostWei = none := by decide
example : tesseract_4d_indexerAcceptOwner tesseract_4d_indexerInit 0 = none := by decide
end LeanVerify
