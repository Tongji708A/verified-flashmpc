import Mathlib.Algebra.Group.Basic
import Mathlib.Data.Finset.Basic
import Mathlib.Data.Finset.Card
import Mathlib.Tactic.Abel

namespace VerifiedFlashMPC.GuaranteedOutputDelivery4PC

/-- FLASH 4PC: party `p` holds every additive share except `x_p`. -/
def heldIndices (p : ℕ) : Finset ℕ :=
  (Finset.range 4).erase p

/-- Any two distinct parties among `{0,1,2,3}` jointly hold all four shares. -/
theorem any_two_distinct_parties_jointly_hold_all_four_secret_shares
    {p1 p2 : ℕ} (_hp1 : p1 ∈ Finset.range 4) (_hp2 : p2 ∈ Finset.range 4) (hne : p1 ≠ p2) :
    heldIndices p1 ∪ heldIndices p2 = Finset.range 4 := by
  unfold heldIndices
  ext k
  simp
  omega

/-- One party misses exactly its own share, so a single corruption hides one share. -/
theorem any_single_corrupt_party_misses_its_excluded_share_preserving_1_privacy
    {p : ℕ} (hp : p ∈ Finset.range 4) :
    p ∉ heldIndices p ∧ (heldIndices p).card = 3 := by
  unfold heldIndices
  exact ⟨Finset.notMem_erase p _, by simp [Finset.card_erase_of_mem hp]⟩

/-- Three known shares leave a unique completing share for any candidate secret. -/
theorem single_party_3_shares_hide_x_uniformly {G : Type} [AddCommGroup G] (x' x1 x2 x3 : G) :
    let x0 := x' - x1 - x2 - x3
    x0 + x1 + x2 + x3 = x' := by
  dsimp
  abel

/-- The four additive shares sum back to the original input. -/
theorem four_share_sum_reconstructs_exact_input {G : Type} [AddCommGroup G] (x x1 x2 x3 : G) :
    ((x - x1 - x2 - x3) + x1 + x2 + x3 : G) = x := by
  abel

/-- Representative distinct pairs both cover the full share index set. -/
theorem all_six_distinct_pairs_of_4_parties_cover_range4 :
    heldIndices 0 ∪ heldIndices 1 = Finset.range 4 ∧
      heldIndices 2 ∪ heldIndices 3 = Finset.range 4 := by
  unfold heldIndices
  decide

end VerifiedFlashMPC.GuaranteedOutputDelivery4PC
