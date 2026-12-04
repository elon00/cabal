import LeanVerify.Invariants
namespace LeanVerify
theorem cabal_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : cabalMint st amt val = none := by
  simp [cabalMint, hLock]

theorem cabal_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * cabalUnitCostWei) : cabalMint st amt val = none := by
  unfold cabalMint
  simp [Nat.not_le_of_lt hUnder]

theorem cabal_zero_owner_rejected (st : ContractState) :
    cabalAcceptOwner st 0 = none := by
  simp [cabalAcceptOwner]
end LeanVerify
