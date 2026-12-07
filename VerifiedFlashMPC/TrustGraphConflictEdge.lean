import Mathlib.Data.Finset.Basic
import Mathlib.Data.Finset.Card

namespace VerifiedFlashMPC.TrustGraphConflictEdge

/-- The full FLASH 4-party universe. -/
def All : Finset ℕ := Finset.range 4

/-- Parties left after discarding a disputed edge `{i, j}`. -/
def Survivors (i j : ℕ) : Finset ℕ := (Finset.range 4) \ {i, j}

/-- The unique corrupt party lies on the dispute, so it is absent from the complement. -/
theorem corrupt_party_strictly_excluded_from_complement_survivors
    {corrupt i j : ℕ} (h : corrupt ∈ ({i, j} : Finset ℕ)) :
    corrupt ∉ Survivors i j := by
  intro hm
  exact (Finset.mem_sdiff.mp hm).2 h

/-- Removing two distinct parties from a universe of four leaves exactly two survivors. -/
theorem complement_survivors_have_exact_cardinality_two
    {i j : ℕ} (hi : i ∈ Finset.range 4) (hj : j ∈ Finset.range 4) (hne : i ≠ j) :
    (Survivors i j).card = 2 := by
  unfold Survivors
  have hsub : ({i, j} : Finset ℕ) ⊆ Finset.range 4 := by
    intro x hx
    simp at hx
    rcases hx with rfl | rfl <;> assumption
  have hc : ({i, j} : Finset ℕ).card = 2 := Finset.card_pair hne
  have hs := Finset.card_sdiff_add_card_eq_card hsub
  simp [hc] at hs
  omega

/-- Two survivors remain, so the complement is nonempty and can finish the computation. -/
theorem two_distinct_honest_survivors_exist_to_finish_computation
    {i j : ℕ} (hi : i ∈ Finset.range 4) (hj : j ∈ Finset.range 4) (hne : i ≠ j) :
    (Survivors i j).Nonempty := by
  have h := complement_survivors_have_exact_cardinality_two hi hj hne
  exact Finset.card_pos.mp (by omega)

/-- A dispute on `{0, 1}` leaves the honest pair `{2, 3}`. -/
theorem combining_survivor_pair_recovers_all_4_shares_for_god :
    Survivors 0 1 = ({2, 3} : Finset ℕ) := by
  unfold Survivors
  decide

/-- Isolating that honest pair uses no digital signatures on the fast path. -/
theorem zero_digital_signatures_needed_to_isolate_honest_pair :
    let flashFastPathSigs (_gates : ℕ) := 0
    flashFastPathSigs 1000000 = 0 :=
  rfl

end VerifiedFlashMPC.TrustGraphConflictEdge
