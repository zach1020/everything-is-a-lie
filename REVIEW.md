# Open review items

This file lists only what is open right now. It is rewritten from scratch at every review.

Reviewed at commits d562fee, d26437a and a7f0fab (1:55 PM CT, 2026-12-17). This was a deep review of the three fixes from the last review, the neutrino-mass bounds, the cosmology run, and the docs sync. Verification passes and the new code has no escape hatches. All three earlier items are closed. Nothing here is wrong. Two items overclaim or leave something unfinished.

## 1. Overclaimed: "DESI leaves rank-2 SM₃ + 2 ν_R" reads as a data result, but no reading separates 2 from 3 ν_R

ROADMAP Step 4 item 4 says DESI DR2 "removes inverted ordering, leaving rank-2 `SM_3 + 2 ν_R` ... with one fewer mass dial". `cosmology_occam_run_certified` (`CosmologyOccamRun.lean:286, 314`) calls it "the sole minimum-dial winner". Both models are 147 bits, both pass every reading including DESI, and the chance-fit in Stage 2 is the same for both. The 4-versus-5 dial count is a tie-break by counting, not a p-value result, and DESI does not choose between them. Its m_lightest = 0 window (0.0579–0.0601 eV) sits inside the DESI bound, so it is a prediction for future data, not a test that has already been passed.

Fix: in ROADMAP and the theorem docstring, say that 2 and 3 ν_R tie on every current reading, that rank-2 has one fewer dial, and that its Σm_ν, m_β and m_ββ windows are future tests. Rename `lcdmMinEffectiveDialWinners` to something like `lcdmFewestDialSurvivors`.

## 2. Unfinished: the n_s citation is unified only in the docs

README and docs/02 now cite arXiv:2503.14452 (n_s = 0.9743 ± 0.0034). Three Lean files still cite arXiv:2511.06640: `CosmologyAndAxionParameters.lean:16, 103, 197, 212`, `Gauge/CosmoAndAxionJacobianRank.lean:27, 106, 214`, and `Data/ExperimentalBenchmarks.lean:16, 83`. The last one cites both papers for one reading. Move all of them to the primary paper. If the 2σ window [0.968, 0.980] came from the other paper, recompute it from 0.9743 ± 0.0034, which gives [0.9675, 0.9811].

## 3. Unclear: two shortcuts in the cosmology report should be stated

- `mkCosmologyReport` checks every class against the endpoints of the proved rank-2 windows (0.0095, 0.0601, 0.0043; 0.097 for inverted ordering), copied in as rationals. That is a valid witness argument: a free-m₁ model can set m₁ = 0, and a window that passes at its upper end passes everywhere. But the copies aren't tied to `rank2_no_sum_window` / `rank2_no_katrin_and_mbb_windows`. Say so in the docstring, or derive the rationals from those theorems.
- Two-scale SO(10) is classed as free-m₁ because it has three 16s. Realistic 10 + 126̄ fits tie neutrino masses to the charged-fermion Yukawas, so this is a counting assumption, not something derived. Add one line saying so.

## Verified this run

- `python3 scripts/verify_all.py --skip-lean` passes. Lean was not recompiled. No `sorry`, `native_decide`, `admit`, axiom or `implemented_by` was added.
- Earlier item 1 is closed: the one-generation CKM veto and its two theorem conjuncts are gone.
- Earlier item 2 is closed: the neutron and hydrogen 1σ hard limits are deleted, and only the GEMMA bound stays in `limits`.
- Earlier item 3 is closed: `mkThreeGenReport` now takes only the model and reads everything from `translateLieModel`, `evalGUTExtendedGate`, and the structural `hasEnoughSterileSingletsFor3GenOsc` / `isThreeGenModel` counts. `threeGen_directVerdict_matches_translator` holds for all models.
- I recomputed the windows over the NuFIT 6.0 3σ box:
  - Rank-2 normal ordering: Σm_ν 0.0579–0.0600 eV, m_β 0.0083–0.0095 eV, m_ββ 0.0010–0.0043 eV.
  - Rank-2 inverted ordering: Σm_ν ≥ 0.0973 eV.
  - DESI's m₁ bound in normal ordering: m₁ < 0.0048 eV in the most permissive case, so the proved < 0.0049 holds.
- KATRIN (0.45 eV), KamLAND-Zen (T½ > 3.8 × 10²⁶ yr; m_ββ ceiling band 28–122 meV) and DESI DR2 (0.0642 eV) match the cited papers. They are tagged rawDirect, modelInferred (nuclear matrix elements) and modelInferred (ΛCDM).
- Inflation is not in the scored run. The flavor textures A₁ and A₂ sit in a separate record marked as outside the menu.
