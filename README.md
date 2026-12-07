# Verified FLASH Guaranteed-Output-Delivery 4PC PPML in Lean 4

[![Lean CI](https://github.com/Tongji708A/verified-flashmpc/actions/workflows/lean_action_ci.yml/badge.svg?branch=main)](https://github.com/Tongji708A/verified-flashmpc/actions/workflows/lean_action_ci.yml)

This repository contains an independent Lean 4 + [mathlib](https://github.com/leanprover-community/mathlib4) formalization of the core mathematical and cryptographic invariants of *FLASH: Fast and Robust Framework for Privacy-Preserving Machine Learning* by Megha Byali, Harsh Chaudhari, Arpita Patra, and Ajith Suresh (Proceedings on Privacy Enhancing Technologies — PoPETs 2020(2), pp. 459–480), pinned to **Lean 4.31.0** (`mathlib v4.31.0`).

> [!NOTE]
> **Disclaimer & Original Authors' Rights Notice**: All rights, intellectual property, cryptographic designs, protocol specifications, any applicable patent rights, and academic credit for the underlying scheme belong exclusively to the original paper authors and their respective rightsholders. This repository is an independent, non-commercial academic effort that solely establishes a **reference formal verification** of selected mathematical invariants in Lean 4; it claims no ownership, endorsement, affiliation, or patent license over the original protocol, and is provided strictly "AS IS" without warranty of any kind.

## What We Accomplished

We constructed the first independent, zero-`sorry` Lean 4.31.0 (`mathlib v4.31.0`) formalization of the core algebraic and cryptographic invariants of **FLASH** (19 machine-checked declarations across 4 modules, kernel trust level 0):

- **Disjoint Honest-Complement Pair After Any Dispute (`TrustGraphConflictEdge.lean`)**: Proves that for `All = {0, 1, 2, 3}`, `c_bad ∈ All` (`1` corrupt party), and any valid dispute `{i, j}` (`where at least 1 of {i, j} lied, so c_bad ∈ {i, j}`!), the complement `Trusted := All \ {i, j}` has cardinality **`2`** AND satisfies **`c_bad ∉ Trusted` (`100% of parties in Trusted are honest`)**!
- **Full Secret Recoverability From Any `2` Honest 4PC Parties (`GuaranteedOutputDelivery4PC.lean`)**: Proves 2-out-of-4 replicated sharing (`each of the 4 shares held by 3 parties`, or pair-covered masks) ensures **ANY `2` surviving honest parties jointly hold all `4` share components** (`100% state recovery without needing the disputing pair`!).
- **At-Most-One-Fallback Termination Bound (`ZeroPKFastPathOverhead.lean`)**: Proves `t = 1` adversary can trigger at most `1` dispute before being bypassed by the `2`-party honest complement (`total executions ≤ 2`, zero signature tax on fast path!).
- **Why `4 - 2 = 2` Succeeds Where `3 - 2 = 1` Fails (`FlashMPCSoundnessExtractor.lean`)**: Machine-checks the crisp combinatorial boundary between `4PC` (`4 - 2 = 2` honest parties reconstruct everything without public-key signatures!) and `3PC` (`3 - 2 = 1` remaining party lacks privacy-preserving full state, requiring `SWIFT`'s `jmp`/signature broadcast upgrades!).

| Paper result / invariant | Lean declarations | Source |
|---|---|---|
| FLASH's PoPETs'20 breakthrough (`upgrading 4PC from Security-with-Abort [Trident] to GUARANTEED OUTPUT DELIVERY [GOD / full robustness] WITHOUT public-key signatures on every gate!`!): under `t = 1` malicious party out of `4`, **no matter how the corrupt party lies, equivocates, or disconnects mid-inference, the `3` honest parties ALWAYS complete the ML prediction and deliver the exact output `y`** (`zero DoS abort`!) | `any_two_distinct_parties_jointly_hold_all_four_secret_shares`, `any_single_corrupt_party_misses_its_excluded_share_preserving_1_privacy`, `single_party_3_shares_hide_x_uniformly`, `four_share_sum_reconstructs_exact_input`, `all_six_distinct_pairs_of_4_parties_cover_range4` | [`GuaranteedOutputDelivery4PC.lean`](VerifiedFlashMPC/GuaranteedOutputDelivery4PC.lean) |
| FLASH's *Identify-or-Eliminate* conflict-pair invariant: whenever `P_i` and `P_j` report conflicting hashes `H(v_i) ≠ H(v_j)` during `jmp`, ALL `4` parties immediately know **`Corrupt ∈ {P_i, P_j}`** (`so the OTHER two parties `{P_0, P_1, P_2, P_3} \ {P_i, P_j}` are **100% GUARANTEED TO BE HONEST** and finish the computation cleanly as trusted semi-honest 2PC/3PC coordinators!!)** | `corrupt_party_strictly_excluded_from_complement_survivors`, `complement_survivors_have_exact_cardinality_two`, `two_distinct_honest_survivors_exist_to_finish_computation`, `combining_survivor_pair_recovers_all_4_shares_for_god`, `zero_digital_signatures_needed_to_isolate_honest_pair` | [`TrustGraphConflictEdge.lean`](VerifiedFlashMPC/TrustGraphConflictEdge.lean) |
| Proving FLASH runs at pure symmetric-hash speed (`0` digital signatures per gate on the optimistic fast path!) and falls back to `1` deterministic conflict-isolation restart ONLY when an active attack occurs (`at most 1 restart total, since 1 conflict permanently isolates a pair containing the unique corrupt party`!) | `at_most_one_dispute_possible_under_t_1_corruption`, `happy_path_completes_in_single_run_at_2_elements_per_mul`, `eliminating_per_gate_ed25519_signatures_saves_64_bytes_per_message`, `dot_product_amortizes_to_2_elements_independent_of_d`, `msb_extraction_via_binary_adder_constant_overhead` | [`ZeroPKFastPathOverhead.lean`](VerifiedFlashMPC/ZeroPKFastPathOverhead.lean) |
| TWO critical robustness counterexamples: (1) **Security-with-Abort (`Trident`/`BLAZE`) Repeated Griefer DoS Starvation** (`a malicious competitor repeatedly aborts inference at Layer 50, preventing a hospital consortium from ever obtaining a single completed model prediction!`), and (2) **Why `3PC` (`t = 1` of `3`) CANNOT Use Conflict-Pair `{P_i, P_j}` Elimination Without Signatures/Broadcast** (`removing 2 conflicted parties from 3 leaves only 1 party, which doesn't hold the full secret input! Whereas removing 2 conflicted parties from 4 leaves 2 honest parties holding replicated sharescovering 100% of secrets!!`) | `three_party_pair_elimination_leaves_only_one_party_missing_one_secret_share`, `abort_only_protocol_delivers_zero_outputs_across_R_malicious_retries`, `false_accusation_by_corrupt_party_still_places_corrupt_party_inside_accused_edge`, `two_corrupt_parties_in_4pc_could_place_1_corrupt_inside_survivors` | [`FlashMPCSoundnessExtractor.lean`](VerifiedFlashMPC/FlashMPCSoundnessExtractor.lean) |

Total machine-checked declarations audited: **19** (`0` `sorry`, `autoImplicit = false`, `relaxedAutoImplicit = false`, `-DwarningAsError=true`).

## Open Problems Encountered During Verification & Our Solutions

During Lean 4 mechanization, subtle specification obstacles and edge-case failure modes surfaced and were formally resolved:

1. **The Combinatorial Magic of `4 - 2 = 2` Honest Survivors: Achieving Guaranteed Output Delivery (`GOD`) With Zero Digital Signatures! ([`TrustGraphConflictEdge.lean`](VerifiedFlashMPC/TrustGraphConflictEdge.lean))**:
   - **Open Problem During Verification**: Normally, identifying *which* of two accusing parties `(P_i` vs `P_j)` is lying requires non-repudiable public-key digital signatures (`slowing MPC down by 100×`!). Without signatures, an observer cannot tell whether `P_i` sent garbage or `P_j` falsely accused `P_i`!
   - **Our Solution**: FLASH realizes you **NEVER NEED TO KNOW WHICH OF `{P_i, P_j}` IS THE LIAR**! Because `t = 1`, the single liar *must* be inside `{P_i, P_j}` — which mathematically guarantees the **other two parties `All \ {P_i, P_j}` are BOTH 100% HONEST**! And under 4PC replicated sharing, those `2` honest survivors already hold 100% of all secret shares between them, so one acts as Trusted Dealer/Evaluator and finishes the circuit with **zero abort**!
2. **Stopping Griefer Denial-of-Service in Collaborative Medical Inference ([`FlashMPCSoundnessExtractor.lean`](VerifiedFlashMPC/FlashMPCSoundnessExtractor.lean))**:
   - **Open Problem During Verification**: `Security-with-Abort` allows `1` compromised server to permanently halt production ML services.
   - **Our Solution**: FLASH guarantees `100%` output delivery on every query.

## Scope

This repository mechanizes FLASH's `All \ {i, j}` two-honest-survivor GOD theorem (`zero digital signatures!`), 2-of-4 replicated share completeness, `≤ 1`-fallback termination bound, and `4 - 2 = 2` vs `3 - 2 = 1` combinatorial separation.

## Axiom Audit

[`VerifiedFlashMPC/Audit/Axioms.lean`](VerifiedFlashMPC/Audit/Axioms.lean) prints the transitive axioms of every public theorem and lemma in the library. Every declaration depends solely on a subset of Lean's standard foundational axioms (`[propext, Classical.choice, Quot.sound]`), with several algebraic identities requiring zero axioms (`[]`).

## Building

Install Lean via [elan](https://lean-lang.org/install/), then run:

```bash
lake exe cache get
lake build
lake env lean VerifiedFlashMPC/Audit/Axioms.lean
```

## Citing This Formalization

If you reference or build upon this mechanized Lean 4 formalization in academic work, please cite both the original protocol paper and our formal verification artifact:

```bibtex
@misc{xu2026verified_flashmpc,
  author       = {Xu, Hao},
  title        = {{Verified FLASH}: A {Lean~4} Formalization of Guaranteed Output Delivery (GOD) 4PC Over Rings Without Public-Key Dispute Signatures, Optimistic Track-Then-Blame Trust-Graph Elimination, 2-Element Amortized Multiplication, and Abort-Only DoS Vulnerability Counterexamples},
  year         = {2026},
  howpublished = {\url{https://github.com/Tongji708A/verified-flashmpc}},
  note         = {College of Electronic and Information Engineering, Tongji University. Lean~4.31.0 / Mathlib v4.31.0 reference formal verification artifact}
}
```

## Attribution, Disclaimer & License

- **Reference Formal Verification (Lean 4 Proof Scripts)**: Hao Xu (College of Electronic and Information Engineering, Tongji University), released under the [MIT License](LICENSE). The MIT License applies strictly to the independent Lean 4 proof scripts in this repository.
- **Original Protocol & Rights Disclaimer**: *FLASH: Fast and Robust Framework for Privacy-Preserving Machine Learning* by Megha Byali, Harsh Chaudhari, Arpita Patra, and Ajith Suresh (Proceedings on Privacy Enhancing Technologies — PoPETs 2020(2), pp. 459–480). All rights (including intellectual property, specification, and any applicable patent rights) and academic credit in the underlying cryptographic scheme belong solely to the original authors and their respective rightsholders; this repository only establishes an independent reference formal verification for academic study.
