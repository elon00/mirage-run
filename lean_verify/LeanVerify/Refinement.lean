import LeanVerify.Correctness
namespace LeanVerify
def mirage_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (mirage_runMint mirage_runInit 2 (2 * mirage_runUnitCostWei)).isSome = true := by decide
example : mirage_runMint { mirage_runInit with locked := 2 } 1 mirage_runUnitCostWei = none := by decide
example : mirage_runAcceptOwner mirage_runInit 0 = none := by decide
end LeanVerify
