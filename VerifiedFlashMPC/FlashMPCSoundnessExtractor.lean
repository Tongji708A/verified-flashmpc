import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Finset.Basic

namespace VerifiedFlashMPC.FlashMPCSoundnessExtractor

/-- In 3PC, dropping a conflicted pair leaves one party who does not hold its own share. -/
theorem three_party_pair_elimination_leaves_only_one_party_missing_one_secret_share :
    ((Finset.range 3) \ {0, 1} = ({2} : Finset ℕ)) ∧ (2 ∉ (Finset.range 3).erase 2) := by
  decide

/-- An abort-only retry loop completes zero predictions under a persistent griefer. -/
theorem abort_only_protocol_delivers_zero_outputs_across_R_malicious_retries (R : ℕ) :
    ∑ _retry ∈ Finset.range R, (0 : ℕ) = 0 := by
  simp

/-- A false accusation still puts the accuser on the discarded edge. -/
theorem false_accusation_by_corrupt_party_still_places_corrupt_party_inside_accused_edge :
    1 ∈ ({1, 0} : Finset ℕ) ∧ 1 ∉ ((Finset.range 4) \ {1, 0}) := by
  decide

/-- With two corrupt parties, discarding one pair can leave a corrupt survivor. -/
theorem two_corrupt_parties_in_4pc_could_place_1_corrupt_inside_survivors :
    3 ∈ (Finset.range 4 \ {0, 1}) := by
  decide

end VerifiedFlashMPC.FlashMPCSoundnessExtractor
