import LeanVerify.Correctness
namespace LeanVerify
def read_meInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (read_meMint read_meInit 2 (2 * read_meUnitCostWei)).isSome = true := by decide
example : read_meMint { read_meInit with locked := 2 } 1 read_meUnitCostWei = none := by decide
example : read_meAcceptOwner read_meInit 0 = none := by decide
end LeanVerify
