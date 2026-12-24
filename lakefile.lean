import Lake
open Lake DSL

package «equal-width-packing-delay» where
  version := v!"0.1.0"
  fixedToolchain := true

require mathlib from git
  "https://github.com/leanprover-community/mathlib4.git" @ "56a005855ea17e0b0958f73ec801ae140b0a1679"

@[default_target]
lean_lib Solution where
  roots := #[`AltRows, `ArbitraryCutoff, `CatalanRows, `Challenge, `CoreBallot, `Counts, `DelayGlobal, `DelayLocal, `DelayPattern, `DelayRestrict, `DelayStrict, `DelayWindow, `DyckSets, `EqualWidthAnswer, `ExactEqualWidth, `Examples, `FiberBounds, `FiberCount, `FiberOrder, `FixedOrder, `GapBallot, `GapCore, `GapEndpoints, `GapEquiv, `GapInverse, `GapRestore, `LiftKeys, `LiftRank, `LiftRetract, `LiftValid, `OrderKey, `Orders, `Pack, `PeerLift, `PeerPattern, `PeerRestrict, `PeerRetract, `PeerRigid, `PeerRows, `PeerWindow, `RestrictUnique, `Solution]
