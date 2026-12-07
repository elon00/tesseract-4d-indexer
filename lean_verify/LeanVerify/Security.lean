import LeanVerify.Invariants
namespace LeanVerify
theorem tesseract_4d_indexer_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : tesseract_4d_indexerMint st amt val = none := by
  simp [tesseract_4d_indexerMint, hLock]

theorem tesseract_4d_indexer_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * tesseract_4d_indexerUnitCostWei) : tesseract_4d_indexerMint st amt val = none := by
  unfold tesseract_4d_indexerMint
  simp [Nat.not_le_of_lt hUnder]

theorem tesseract_4d_indexer_zero_owner_rejected (st : ContractState) :
    tesseract_4d_indexerAcceptOwner st 0 = none := by
  simp [tesseract_4d_indexerAcceptOwner]
end LeanVerify
