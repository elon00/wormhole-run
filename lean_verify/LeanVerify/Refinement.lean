import LeanVerify.Correctness
namespace LeanVerify
def wormhole_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (wormhole_runMint wormhole_runInit 2 (2 * wormhole_runUnitCostWei)).isSome = true := by decide
example : wormhole_runMint { wormhole_runInit with locked := 2 } 1 wormhole_runUnitCostWei = none := by decide
example : wormhole_runAcceptOwner wormhole_runInit 0 = none := by decide
end LeanVerify
