import LeanVerify.Correctness
namespace LeanVerify
def circus_harrier_proberInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (circus_harrier_proberMint circus_harrier_proberInit 2 (2 * circus_harrier_proberUnitCostWei)).isSome = true := by decide
example : circus_harrier_proberMint { circus_harrier_proberInit with locked := 2 } 1 circus_harrier_proberUnitCostWei = none := by decide
example : circus_harrier_proberAcceptOwner circus_harrier_proberInit 0 = none := by decide
end LeanVerify
