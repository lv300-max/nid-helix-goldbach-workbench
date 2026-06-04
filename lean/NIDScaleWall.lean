import Mathlib

open Nat

/-!
# NID / HELIX SCALE WALL LAW
# Full Lean Web / Mathlib Single-File Version

Locks:

1. finite road
2. blocker ceiling
3. wall lane shape
4. scale law invariance
5. blocker facts
6. OPEN30 lanes
7. active doors G(C)
8. ghost tracks
9. blocker wall K_p(C)
10. total blocker wall K(C)
11. K(C) is inside G(C)
12. survivor doors G(C) \ K(C)
13. finite unique coverage shape
14. total blockade / bad center shape
15. mirror doors L = C - g, R = C + g
16. mirror sum closure

This file does NOT prove Goldbach.
It formalizes the NID engine shape and the core logical objects.
-/

/- ============================================================
   ROAD
   ============================================================ -/

def NID_Road (C : ℕ) : Finset ℕ :=
  Finset.range (C - 1)

theorem nid_road_membership
  (C g : ℕ) :
  g ∈ NID_Road C ↔ g < C - 1 := by
  unfold NID_Road
  simp

/- ============================================================
   BLOCKERS
   ============================================================ -/

def NID_Blockers (C : ℕ) : Finset ℕ :=
  (Finset.range (Nat.sqrt (2 * C) + 1)).filter
    (fun p => Nat.Prime p ∧ p ≥ 7)

theorem nid_blocker_membership
  (C p : ℕ) :
  p ∈ NID_Blockers C ↔
    p < Nat.sqrt (2 * C) + 1 ∧ Nat.Prime p ∧ p ≥ 7 := by
  unfold NID_Blockers
  simp

theorem nid_blocker_is_prime
  (C p : ℕ) (hp : p ∈ NID_Blockers C) :
  Nat.Prime p := by
  have h := (nid_blocker_membership C p).mp hp
  exact h.2.1

theorem nid_blocker_ge_seven
  (C p : ℕ) (hp : p ∈ NID_Blockers C) :
  p ≥ 7 := by
  have h := (nid_blocker_membership C p).mp hp
  exact h.2.2

theorem nid_blocker_le_sqrt
  (C p : ℕ) (hp : p ∈ NID_Blockers C) :
  p ≤ Nat.sqrt (2 * C) := by
  have h := (nid_blocker_membership C p).mp hp
  exact Nat.lt_succ_iff.mp h.1

/- ============================================================
   WALL LANES
   ============================================================ -/

def Is_Wall_Lane (g C p : ℕ) : Prop :=
  g ≡ C [MOD p] ∨ (g + C) % p = 0

theorem nid_wall_lane_shape
  (g C p : ℕ) :
  Is_Wall_Lane g C p ↔
    (g ≡ C [MOD p] ∨ (g + C) % p = 0) := by
  unfold Is_Wall_Lane
  rfl

/- ============================================================
   SCALE LAW
   ============================================================ -/

theorem nid_helix_scale_law_invariant
  (C₁ C₂ : ℕ) :
  (∀ g ∈ NID_Road C₁,
    ∀ p ∈ NID_Blockers C₁,
      Is_Wall_Lane g C₁ p ↔
        (g ≡ C₁ [MOD p] ∨ (g + C₁) % p = 0))
  ∧
  (∀ g ∈ NID_Road C₂,
    ∀ p ∈ NID_Blockers C₂,
      Is_Wall_Lane g C₂ p ↔
        (g ≡ C₂ [MOD p] ∨ (g + C₂) % p = 0)) := by
  constructor
  · intro g hg p hp
    exact nid_wall_lane_shape g C₁ p
  · intro g hg p hp
    exact nid_wall_lane_shape g C₂ p

/- ============================================================
   OPEN30
   ============================================================ -/

def Is_Open30 (n : ℕ) : Prop :=
  n % 30 = 1 ∨
  n % 30 = 7 ∨
  n % 30 = 11 ∨
  n % 30 = 13 ∨
  n % 30 = 17 ∨
  n % 30 = 19 ∨
  n % 30 = 23 ∨
  n % 30 = 29

instance instDecidableIsOpen30 (n : ℕ) : Decidable (Is_Open30 n) := by
  unfold Is_Open30
  infer_instance

/- ============================================================
   ACTIVE DOORS G(C)
   ============================================================ -/

def Is_Active_Door (g C : ℕ) : Prop :=
  g ∈ NID_Road C ∧
  Is_Open30 (C - g) ∧
  Is_Open30 (C + g)

def NID_ActiveDoors (C : ℕ) : Finset ℕ :=
  (NID_Road C).filter
    (fun g => Is_Open30 (C - g) ∧ Is_Open30 (C + g))

theorem nid_active_door_membership
  (C g : ℕ) :
  g ∈ NID_ActiveDoors C ↔
    g ∈ NID_Road C ∧
    Is_Open30 (C - g) ∧
    Is_Open30 (C + g) := by
  unfold NID_ActiveDoors
  simp

theorem nid_active_door_shape
  (C g : ℕ) :
  Is_Active_Door g C ↔
    g ∈ NID_Road C ∧
    Is_Open30 (C - g) ∧
    Is_Open30 (C + g) := by
  unfold Is_Active_Door
  rfl

/- ============================================================
   GHOST TRACKS
   ============================================================ -/

def Is_Ghost_Track (g C : ℕ) : Prop :=
  g ∈ NID_Road C ∧ ¬ Is_Active_Door g C

theorem nid_ghost_track_shape
  (C g : ℕ) :
  Is_Ghost_Track g C ↔
    g ∈ NID_Road C ∧ ¬ Is_Active_Door g C := by
  unfold Is_Ghost_Track
  rfl

/- ============================================================
   BLOCKER WALL SET K_p(C)
   ============================================================ -/

instance instDecidableIsWallLane (g C p : ℕ) :
  Decidable (Is_Wall_Lane g C p) := by
  unfold Is_Wall_Lane
  infer_instance

def NID_BlockerWall (C p : ℕ) : Finset ℕ :=
  (NID_ActiveDoors C).filter
    (fun g => Is_Wall_Lane g C p)

theorem nid_blocker_wall_membership
  (C p g : ℕ) :
  g ∈ NID_BlockerWall C p ↔
    g ∈ NID_ActiveDoors C ∧
    Is_Wall_Lane g C p := by
  unfold NID_BlockerWall
  simp

theorem nid_blocker_wall_membership_expanded
  (C p g : ℕ) :
  g ∈ NID_BlockerWall C p ↔
    g ∈ NID_ActiveDoors C ∧
      (g ≡ C [MOD p] ∨ (g + C) % p = 0) := by
  unfold NID_BlockerWall Is_Wall_Lane
  simp

/- ============================================================
   TOTAL BLOCKER WALL K(C)
   ============================================================ -/

def NID_TotalBlockerWall (C : ℕ) : Finset ℕ :=
  (NID_Blockers C).biUnion
    (fun p => NID_BlockerWall C p)

theorem nid_total_blocker_wall_membership
  (C g : ℕ) :
  g ∈ NID_TotalBlockerWall C ↔
    ∃ p, p ∈ NID_Blockers C ∧
      g ∈ NID_BlockerWall C p := by
  unfold NID_TotalBlockerWall
  simp

theorem nid_total_blocker_wall_membership_expanded
  (C g : ℕ) :
  g ∈ NID_TotalBlockerWall C ↔
    ∃ p, p ∈ NID_Blockers C ∧
      g ∈ NID_ActiveDoors C ∧
      Is_Wall_Lane g C p := by
  unfold NID_TotalBlockerWall NID_BlockerWall
  simp

/- ============================================================
   K(C) ⊆ G(C)
   ============================================================ -/

theorem nid_blocker_wall_subset_active
  (C p g : ℕ) :
  g ∈ NID_BlockerWall C p →
    g ∈ NID_ActiveDoors C := by
  intro hg
  have h := (nid_blocker_wall_membership C p g).mp hg
  exact h.1

theorem nid_total_wall_subset_active
  (C g : ℕ) :
  g ∈ NID_TotalBlockerWall C →
    g ∈ NID_ActiveDoors C := by
  intro hg
  have h := (nid_total_blocker_wall_membership C g).mp hg
  rcases h with ⟨p, hp, hgp⟩
  exact nid_blocker_wall_subset_active C p g hgp

/- ============================================================
   SURVIVOR DOOR
   G(C) \ K(C)
   ============================================================ -/

def Is_Survivor_Door (g C : ℕ) : Prop :=
  g ∈ NID_ActiveDoors C ∧
  g ∉ NID_TotalBlockerWall C

theorem nid_survivor_door_shape
  (C g : ℕ) :
  Is_Survivor_Door g C ↔
    g ∈ NID_ActiveDoors C ∧
    g ∉ NID_TotalBlockerWall C := by
  unfold Is_Survivor_Door
  rfl

theorem nid_survivor_is_active
  (C g : ℕ) :
  Is_Survivor_Door g C →
    g ∈ NID_ActiveDoors C := by
  intro h
  exact h.1

theorem nid_survivor_not_blocked
  (C g : ℕ) :
  Is_Survivor_Door g C →
    g ∉ NID_TotalBlockerWall C := by
  intro h
  exact h.2

/- ============================================================
   FINITE UNIQUE COVERAGE SHAPE
   G(C) \ K(C) ≠ empty
   ============================================================ -/

def Finite_Unique_Coverage (C : ℕ) : Prop :=
  ∃ g, Is_Survivor_Door g C

theorem finite_unique_coverage_shape
  (C : ℕ) :
  Finite_Unique_Coverage C ↔
    ∃ g, g ∈ NID_ActiveDoors C ∧
      g ∉ NID_TotalBlockerWall C := by
  unfold Finite_Unique_Coverage Is_Survivor_Door
  rfl

theorem finite_unique_coverage_gives_unblocked_active
  (C : ℕ) :
  Finite_Unique_Coverage C →
    ∃ g, g ∈ NID_ActiveDoors C ∧
      g ∉ NID_TotalBlockerWall C := by
  intro h
  exact (finite_unique_coverage_shape C).mp h

/- ============================================================
   NO BAD CENTER SHAPE
   ============================================================ -/

def Total_Blockade (C : ℕ) : Prop :=
  ∀ g, g ∈ NID_ActiveDoors C → g ∈ NID_TotalBlockerWall C

theorem total_blockade_no_survivor
  (C : ℕ) :
  Total_Blockade C →
    ¬ Finite_Unique_Coverage C := by
  intro hBlock hCover
  rcases hCover with ⟨g, hgSurv⟩
  have hgActive : g ∈ NID_ActiveDoors C :=
    nid_survivor_is_active C g hgSurv
  have hgBlocked : g ∈ NID_TotalBlockerWall C :=
    hBlock g hgActive
  have hgNotBlocked : g ∉ NID_TotalBlockerWall C :=
    nid_survivor_not_blocked C g hgSurv
  exact hgNotBlocked hgBlocked

theorem survivor_breaks_total_blockade
  (C : ℕ) :
  Finite_Unique_Coverage C →
    ¬ Total_Blockade C := by
  intro hCover hBlock
  exact total_blockade_no_survivor C hBlock hCover

def Bad_Center (C : ℕ) : Prop :=
  Total_Blockade C

theorem bad_center_shape
  (C : ℕ) :
  Bad_Center C ↔ Total_Blockade C := by
  unfold Bad_Center
  rfl

theorem finite_unique_coverage_no_bad_center
  (C : ℕ) :
  Finite_Unique_Coverage C →
    ¬ Bad_Center C := by
  intro hCover hBad
  have hBlock : Total_Blockade C :=
    (bad_center_shape C).mp hBad
  exact survivor_breaks_total_blockade C hCover hBlock

/- ============================================================
   MIRROR DOORS
   L = C - g
   R = C + g
   ============================================================ -/

def NID_LeftDoor (C g : ℕ) : ℕ :=
  C - g

def NID_RightDoor (C g : ℕ) : ℕ :=
  C + g

theorem nid_mirror_sum
  (C g : ℕ) (hg : g ≤ C) :
  NID_LeftDoor C g + NID_RightDoor C g = 2 * C := by
  unfold NID_LeftDoor NID_RightDoor
  omega

/- ============================================================
   ROAD GIVES MIRROR GUARD
   g ∈ NID_Road C ⇒ g ≤ C
   ============================================================ -/

theorem nid_road_g_le_C
  (C g : ℕ) :
  g ∈ NID_Road C →
    g ≤ C := by
  intro hg
  have hlt : g < C - 1 :=
    (nid_road_membership C g).mp hg
  omega

theorem nid_mirror_sum_from_road
  (C g : ℕ) :
  g ∈ NID_Road C →
    NID_LeftDoor C g + NID_RightDoor C g = 2 * C := by
  intro hg
  have hle : g ≤ C := nid_road_g_le_C C g hg
  exact nid_mirror_sum C g hle

theorem nid_active_door_mirror_sum
  (C g : ℕ) :
  g ∈ NID_ActiveDoors C →
    NID_LeftDoor C g + NID_RightDoor C g = 2 * C := by
  intro hg
  have hRoad : g ∈ NID_Road C :=
    (nid_active_door_membership C g).mp hg |>.1
  exact nid_mirror_sum_from_road C g hRoad
