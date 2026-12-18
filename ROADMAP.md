# Roadmap

**Goal: become the machine-checked reference for the symmetry layer of four-dimensional physics.**

That means three things, all proved in Lean:

1. which symmetry groups and particle contents are mathematically consistent;
2. what the symmetry of spacetime allows particles to be;
3. how many genuine predictions a model makes.

Two things are out of reach for this or any formalization project, and we do not pretend otherwise: a rigorous interacting quantum field theory in four dimensions (the Yang–Mills mass-gap problem), and an explanation of why the Standard Model's numbers have the values they do.

**How we will know it worked:** other people use it. That means contributions accepted into [Mathlib](https://github.com/leanprover-community/mathlib4), and physicists who have read the formal statements and agree they say what they claim. Line counts and theorem counts do not measure success.

---

## Step 1: Finish, then shrink

- **Close the one open question about measured data.** Prove, for every extension in the 108-model compiled catalog, that none passes a tested prediction on already-measured quantities. Done.
- **Say "prediction" one way everywhere.** Every document reports two numbers separately: predictions about quantities already measured (tested), and predictions about quantities not yet measured (future).
- **Shrink the library.** Move superseded code to `archive/` instead of deleting it. The library everything else depends on should get smaller, with nothing lost that a current result needs.
- **Rewrite everything a person reads** in plain language: this roadmap, the README, the paper, the atlas, and the background chapters.

**Done when:** the whole-catalog proof compiles, the live library is smaller than it is today, and the full verification (`python3 scripts/verify_all.py`) passes.

## Step 2: Representation theory, given to Mathlib

Representation theory (how symmetries act on particles) is the bottleneck for everything after this. We will build it to the standard Mathlib maintainers accept, and contribute it upstream.

- **Highest-weight theory (all-rank classification proved; Mathlib PR prep open).** Every dominant integral weight of a finite-dimensional split semisimple Lie algebra gives a unique irreducible module satisfying the Weyl character and dimension formulas, at every rank over ℂ and over every characteristic-zero field where the algebra is split (with Cartan triangularizability derived automatically on every finite-dimensional module, even over ℚ and ℝ, and a formal `WithWeightOrder` `PartialOrder` instance). Remaining Mathlib PR work is removing the project namespace and Zulip coordination.
- **Weyl character, dimension, spinor, and trace formulas (all-rank & arbitrary-weight SU(N) cubic traces proved).** All-rank Weyl character and dimension formulas, the universal quadratic Dynkin trace, all-rank SO(2k) and SO(2k + 1) spinors with unified mod-8 Bott periodicity, and arbitrary-weight SU(N) (N ≥ 3) cubic anomaly traces are proved. For every N ≥ 3 and every dominant partition, the irreducible highest-weight module simultaneously realizes the Weyl dimension, quadratic Dynkin trace, and full off-Cartan cubic anomaly trace, unifying real-module anomaly soundness across every simple Killing–Cartan family.
- **Exceptional root systems, anomaly safety, and concrete bridges (proved across all five exceptionals).** Concrete root systems for F₄, E₆, E₇, and E₈ match Mathlib's Cartan matrices and prove anomaly safety for every representation, joining SO(3), SO(5), SO(n ≥ 7), Sp(2n), and G₂. Concrete module bridges are proved for G₂, F₄ (52-dim Der(J₃(𝕆)) on 26-dim J₃⁰(𝕆)), E₆ (27-dim), E₇ (133-dim inside sp(56) on 56-dim Freudenthal space with κ = 3 Tr₅₆), and E₈ (248-dim simple algebra with actual commuting Lie subalgebras so(16), e₆ ⊕ su(3), and so(10) ⊕ su(4) and internal direct-sum module branchings 120 ⊕ 128, (78 ⊕ 8) ⊕ 81 ⊕ 81, and (45 ⊕ 15) ⊕ 60 ⊕ 64 ⊕ 64).
- **Compact Lie groups and characters (all four classical families and all-dim Spin(n) covers proved; Spin(n ≥ 7) Haar and exceptionals open).** With Mathlib's normalized Haar measure, Weyl integration and Schur orthogonality are proved at all ranks for SU/U/PSU(N), Sp/PSp(k), SO(2k + 1), SO/PSO(2k), Spin(4), and Spin(5) = Sp(2). In every dimension, real Clifford Spin(n) has Cartan–Dieudonné double cover Spin(n) → SO(n) with exact ℤ₂ kernel and center classification (ℤ₂, ℤ₄, ℤ₂ × ℤ₂). Maximal-torus orthogonality also covers G₂, F₄, and E₆ (|W| = 51840, ℤ₃ center, outer charge conjugation); Spin(n ≥ 7) and exceptional Haar integration remain open.

Details and Mathlib-gap notes live in [the symmetry library](docs/03-the-symmetry-library.md#highest-weight-representation-theory). Before opening a PR, check live Mathlib PRs and post on the [Lean Zulip](https://leanprover.zulipchat.com/).

**Done when:** at least one piece is merged into Mathlib, and anomaly safety covers every simple Lie algebra from first principles.

## Step 3: Two landmarks

Mathematical work for the done-when criteria is complete; waiting on physicist review.

**An anomaly calculator proven complete.** Give it a symmetry group and bounds on particles, representations, and charges. It lists *every* consistent spectrum within those bounds, proving none is missing.

*Status:* Proved sound and complete for arbitrary compact reductive products across every simple type. Every dominant weight builds an irreducible module realizing the Weyl dimension, quadratic Dynkin trace, and full off-Cartan cubic anomaly trace simultaneously—unconditionally over ℂ and over every split characteristic-zero algebra—so symbolic anomaly cancellation holds iff actual off-Cartan cubic traces vanish. Independent physicist review remains open. See [the symmetry library](docs/03-the-symmetry-library.md#certified-anomaly-enumeration).

**Particles from spacetime symmetry (Wigner's classification).** In two stages:

- First, the finite-dimensional part: momentum orbits (massive, massless, tachyonic, zero), little groups, discrete spin, quantized helicity, the Poincaré algebra of 4D spacetime (10 generators) with Pauli–Lubanski Casimirs, the SL(2, ℂ) spinor bridge, the full Lorentz quotient O(1, 3)/SO⁺(1, 3) ≅ ℤ₂ × ℤ₂, Dirac P/C/CPT, and 4D Majorana–Weyl equivalence and no-go. *Status:* Proved; physicist review pending. See [the symmetry library](docs/03-the-symmetry-library.md#spacetime-symmetry-wigners-momentum-orbits-and-little-groups).
- Second, Wigner's $L^2(\text{orbit}, d^3p/2E)$ unitary representations: proved across all five families (massive spin-$j$, massless helicity, continuous-spin, zero-momentum trivial and $\mathrm{SL}(2,\mathbb{C})$ principal series, tachyonic), with full strong continuity and 10-pair inequivalence. From first principles we prove Bochner's theorem on $\mathbb{R}^4$, SNAG PVM existence/uniqueness, constant-rank direct-integral models, $\mathrm{SU}(2)$ Peter–Weyl, $\mathrm{ISO}(2)$ classification, and non-abelian cocycle reduction, yielding unconditional exhaustiveness on the nonzero causal cone ($p^2 \ge 0, p \ne 0$): positive/past massive (unique $m, j$) and positive/past massless (unique helicity $k/2$ or continuous-spin $(\rho, \varepsilon)$, no $1 < d < \infty$). At $p = 0$, $U$ factors through $\mathrm{SL}(2,\mathbb{C})$ (finite-dimensional irreps trivial). *Non-blocking stretch goals:* infinite-dimensional $p = 0$ $\mathrm{SL}(2,\mathbb{C})$ and tachyonic $\mathrm{SU}(1,1)$ classifications.

Only after that come the full scattering no-go theorems (Coleman–Mandula, Haag–Łopuszański–Sohnius, dynamical CPT, spin-statistics). Their S-matrix hypotheses are subtle; so far we have proved the algebraic last step of Coleman–Mandula (plus the 11-generator Weyl dilatation loophole), the 4D 𝒩 = 1 super-Poincaré algebra with Witten index and 𝒩 = 2 BPS bound, and the 15-generator 4D conformal algebra so(2, 4) ≅ su(2, 2).

**Done when:** the calculator's completeness proof compiles (done), the first stage of Wigner's classification compiles (done), and at least one physicist has reviewed the statements (open).

## Step 4: The Occam's-razor compiler

Compiler development is on hold while work advances Step 5.

**The question it answers:** does any model built from Lie-algebra symmetries predict instrument readings better than treating every reading as a free number? The compiler answers this for every consistent Lie model up to a chosen size. It scores models only on measurements with error bars.

It has four parts, joined by one contract.

1. **The menu.** Every consistent Lie model up to a size, with nothing skipped. A model is a gauge group, its particle content, and every interaction term the symmetry allows, each with a free coefficient. The anomaly calculator and the existing operator compilers build it. Each model gets a description length: the number of bits needed to write it down.
2. **The translator.** It takes any menu model and returns predicted readings plus an output-side parameter count, or says it cannot score the model. It has three layers:
   - *From group theory alone (proved):* electric charges, processes the symmetry forbids, mass relations from symmetry breaking, and the running of the force strengths.
   - *Numerical (computed, not proved):* loop-level masses, decay rates and collision rates from standard external tools, with a stated tolerance. Lean checks the inputs and the parameter count.
   - *Detector level (later):* predicted event counts compared with published binned data.
3. **The data.** Instrument readings with uncertainties and correlations, or one-sided limits, each with a citation. Every input is tagged as a direct reading or as inferred through a named model. A model's internal quantities, such as hypercharges or quark charges, are never data.
4. **The scoring.** One joint χ² test per model per view at α = 0.05, fixed before evaluating any data, summing χ² over all tested continuous readings with dof equal to the total tested predictions (one-sided limits stay as hard bounds outside the χ²). Surviving models beat the baseline only if their chance-fit probability is below α · 2^(−L), keeping the infinite-menu false-discovery rate at most α. Models are ranked by output-side parameters, ties stay ties, and every model is compared with a structureless baseline that treats each reading as a free number.

**Every report states:** the size reached, the share of the menu the translator could score, a run on direct readings only next to the full run, and the share of α left for models beyond the size reached.

**Order of work:**
1. The contract and the complete menu. *Done for the one-generation structural box.*
2. The group-theory translator, scored on short-path readings: charge-neutrality limits, neutrino oscillations, limits on proton decay and a muon turning into an electron and a photon, and the W and Z masses. *Done for the one-generation box, with two-sided kernel-checked certificates ruling out continuous `U(1)` and discrete `ℤ_n` symmetries.*
3. Description-length scoring and the first run over a stated box. *Done for a one-generation box of 546 models (at most 6 fermion multiplets, 2 color-singlet scalars) under one combined raw and run-length code (`1 + min(L_raw, L_rle)`). Leftover `α` covers everything outside: three generations, vector-like or uncharged spectra, colored or larger scalars, and other gauge groups. At `α = 0.05`, 312 models are scored; 25 beat the baseline on direct laboratory readings (proved, 171-bit / 103-bit Dirac horizon), and 10 custodial models tie with computed W mass (182-bit `modelInferred` horizon), led by Majorana SM plus `ν_R` and Higgs at 128 bits. Charge neutrality carries every win.*
4. Three generations, cosmology, and the numerical layer. *Three-generation and neutrino-cosmology benchmarks done; numerical layer open. The run-length option was fixed before computing exact lengths (raw 3-gen SM: 285–371 bits). Under one joint `χ²` over all predicted readings, minimal `SU(5)` and Witten `SO(10)` fail; CKM alone gives `p ≈ 0.024`, while jointly `SM_3 + 2/3 ν_R` (`147` bits, `p ≈ 0.19`) and two-scale `126̄_H` `SO(10)` (`147–151` bits, `p ≈ 0.15`) win. KATRIN and KamLAND-Zen's NME band pass all survivors; DESI DR2 (`ΛCDM`) cuts inverted ordering. `2` and `3 ν_R` tie on every current reading; rank-2 has one fewer dial, with future mass-window tests.*
5. Detector-level comparison. *Open.*

Already proved and reusable: parameter and prediction counts for every model in the 108-model catalog, quark, lepton, seesaw and grand-unified Yukawa compilers, a scalar-potential compiler, a certified singlet engine for trilinear and quartic terms, 1-loop and 2-loop running of the force strengths, a χ² selector with provenance tags and one-sided limits, two-sided Abelian lepton-number certificates, and the kernel-checked 546-model one-generation box run ([details](docs/01-what-is-a-parameter.md)).

**Done when:** one run over every consistent Lie model up to a stated size, scored on direct readings at α = 0.05, reports which models, if any, beat the structureless baseline. The report gives the coverage and the remaining α, and every number in it is either proved or labeled as computed. *Met for the stated one-generation structural box; three-generation and neutrino-cosmology benchmarks done; the numerical layer remains open.*

## Step 5: Longer term
- **Generalized symmetries (1-form, discrete 2-group, Tambara–Yamagami, finite Abelian SymTFT, and minimal Abelian TQFT condensation proved; full 4D ABJ defects & general non-Abelian categorical open).** Proved: AST SU(N) 1-form lattices (σ₁(N)), matter screening, SM ℤ₆/Γ electric and U(1) magnetic 1-form symmetries, discrete 2-group Postnikov 3-cocycles (H³(Bℤ₂, ℤ₂) ≠ 0), Tambara–Yamagami TY(A, χ, ε) fusion categories with full pentagon equations, and finite Abelian SymTFT Z(Vec_{ℤ_N}) bosonic Lagrangian algebras (exact count d(N), electric–magnetic duality (e, m) ↦ (m, e)). Encoded: invertibility arithmetic for rational axial rotations under abelian ABJ anomalies. Full 4D ABJ defect constructions, continuous, and general non-Abelian categorical symmetries remain open.

  For minimal Abelian TQFTs 𝒜^{M,p} with gcd(|p|, M) = 1, Lean proves unitary modular S-matrices and idempotent condensation projectors for every M ≥ 1, and for odd M proves the quadratic Gauss sum norm √M, braided stacking equivalence 𝒜^{M,p} ⊠ 𝒜^{M,−p} ≃ Z(Vec_{ℤ_M}), and the odd-order ABJ defect bridge.

  For the non-Abelian fusion category Rep(S₃), Lean constructs the concrete real representations of S₃, proves Schur character orthogonality and the fusion ring (1, ε, ρ with ρ ⊗ ρ = 1 ⊕ ε ⊕ ρ), builds explicit real orthogonal F-symbols, and verifies every pentagon coherence equation across all 3⁹ labellings.

  For the dihedral group D₈, Lean constructs all five irreducible real representations, proves Schur orthogonality and the TY(ℤ₂ × ℤ₂) fusion ring, builds explicit D₈-equivariant Clebsch–Gordan intertwiners, and derives all eight associator and 6j recoupling identities directly from the D₈ matrices, matching tyFSymbol(χ_off, +1) (proving Rep(D₈) ≃ TY(ℤ₂ × ℤ₂, χ_off, +1) and separating it from Rep(Q₈), χ_diag, and anomalous TY(ℤ₂)).

  Each normalized Postnikov cocycle with an action on the coefficients gives a skeletal monoidal groupoid in Lean. Every object has a tensor inverse. Intertwining isomorphisms of the group and coefficients induce a monoidal equivalence exactly when the pushed-forward and target cocycles differ by a twisted coboundary. For ℤ₂ acting by negation on any abelian group A, the classes are indexed by A/2A. For any cyclic group ℤₙ acting trivially on A, H³(Bℤₙ, A) is classified by the n-torsion subgroup A[n], giving exactly gcd(n, m) classes for A = ℤₘ and trivial cohomology for A = ℤ.

  On compact Lie groups, Lean classifies Z(SU(N)) ≃ ℤₙ for every N ≥ 1, proves charge conjugation is outer for N ≥ 3 (inner for SU(2)) and induces exact negation on Z(SU(N)) (unique 2-group class for odd N, two classes for even N, nonsplit witness on Spin(6) = SU(4)), and proves parity swap on Spin(4) = SU(2) × SU(2) is outer on Z(Spin(4)) ≃ ℤ₂ × ℤ₂ with vanishing H³.

  For two cyclic charge factors ℤₙ × ℤₙ, Lean classifies the bosonic subgroups whose projection onto the electric charges is bijective (exactly N for every N ≥ 1). For prime order p, Lean classifies all bosonic Lagrangian subgroups of order p² into one pure magnetic subgroup, p + 1 rank-one mixed subgroups, and p transverse graphs, giving 2p + 2 in total (6 for ℤ₂ × ℤ₂) together with electric–magnetic duality.

  For the non-Abelian SymTFT Z(Vec_{S₃}) = 𝒟(S₃), Lean constructs all eight simple anyons directly from conjugacy classes and centralizers of S₃, derives the modular S and T matrices from the Dijkgraaf–Pasquier–Roche group sum, proves S² = 1, S†S = 1, (ST)³ = S², Verlinde fusion integrality, and C ↔ F bulk duality, and classifies all four bosonic Lagrangian boundary vectors (explicitly ruling out the modular-invariant bosonic fake A + B + C + F via the Verlinde inequality at (C, F)).
- **Topology from scratch (5D, 4D, 3D, and 2D Dirac η-invariants proved; bordism completeness open).** From Cl(6) on S⁵, we derive η(ℝℙ⁵) = ∓1/8 (Dai–Freed ∓1/16), L₅(4) limits (±5/16, ±3/16), and the Wang–Wen–Witten ℤ₁₆ phase condition 15 n_g + n_{ν_R} ≡ 0 (mod 16) with X = 5(B−L) − 4Y ≡ 1 (mod 4). From Cl(5) on S⁴ with a real quaternionic Kramers operator, we prove η_ℂ(ℝℙ⁴) = ±1/4, the Kramers-halved Pin⁺ Abel limit η(ℝℙ⁴) = ±1/8, and ℤ₁₆ Dai–Freed phase periodicity (bordism invariance on Ω₄^{Pin⁺} is from the literature). From Cl(4) on S³, we prove η(L(m; 1)) = −(m² − 1)/(6m) for all m ≥ 2.

  From Cl(3) on S² with a real quaternionic Kramers operator, Lean proves η_ℂ(ℝℙ²) = ±1/2, the Kramers-halved Pin⁻ Abel limit η(ℝℙ²) = ±1/4, exact ℤ₈ Dai–Freed phase periodicity, and the Smith-cascade identity η(ℝℙ²) = 2 η(ℝℙ⁴) (bordism invariance on Ω₂^{Pin⁻} is from the literature). From the exact periodic ℤ[ℤₘ] resolution, Lean computes H_k(Bℤₘ, A) at all degrees, derives the Atiyah–Hirzebruch E² total-degree-5 order m² gcd(m, 2)² (16 at m = 2, 9 at m = 3, 25 at m = 5), and proves Wu's formula Sq(v) = w, orientability/Spin/Pin± criteria, Stiefel–Whitney cobordism numbers on ℝℙⁿ, and Chern/Spin classes on ℂℙⁿ. Full Spin- and Pin-bordism completeness remains open.

  For homogeneous five-dimensional lens spaces L₅(m), Lean derives the Abel limit of the Dirac spectral asymmetry in closed rational form at every cyclic order m ≥ 2 and every odd twist q = 2r + 1 < 2m: −(2qm² − 3(q² − 1)m + q(q² − 3))/(24m). At q = 1 this simplifies to −(m² − 1)/(12m) (recovering −1/8, −2/9, −5/16, −2/5, −35/72 for m = 2..6), at q = 3 to −(m − 1)(m − 3)/(4m) (−3/16 at m = 4), with exact Dai–Freed phase periodicity (24m / gcd(m² − 1, 24m)) ∣ N.
- **Lattice gauge theory.** For all SU(N) (N ≥ 2, with explicit SU(2) and SU(3) QCD benchmarks), we prove finite-volume 4D link-plane Osterwalder–Schrader reflection positivity, complete Mathlib OS Hilbert space reconstruction with variance positivity, symmetric positive-semidefinite Wilson transfer operators, unique gauge-invariant Perron–Frobenius ground states, finite-volume Doeblin spectral-gap lower bounds (vanishing exponentially with spatial volume), exact 1 × 1 single-plaquette bounds (≤ (β/N) exp(βN)), and decoupled R × T product-Haar Wilson-loop area laws (log(N/β) − βN ≤ σ_N(β)). Thermodynamic limits, uniform bounds for nonzero spatial plaquette coupling, continuum limits, and the 4D Yang–Mills mass gap remain open.

  For ℤ₂ with temporal plaquettes only, the transfer operator contracts mean-zero observables by at most tanh β, independently of the number of spatial links. The bound also holds for gauge-invariant observables, and a square Wilson loop has eigenvalue (tanh β)⁴. For non-Abelian SU(2) with temporal plaquettes only and Haar measure, Lean diagonalizes the transfer operator on all product spin characters with Bessel-ratio eigenvalues λₙ(β) = b_{n+1}(β)/b₁(β), proves the volume-uniform bound max(λ₁(β), λ₂(β)) < 1 for every β > 0 on all nonconstant product-character sectors, preserves residual 3D gauge invariance, and proves exact eigenvalue λ₁(β)⁴ on gauge-invariant 4-link square Wilson loops.

  For coupled 4D ℤ₂ lattice gauge theory on a finite box with free boundary conditions at nonzero isotropic coupling β > 0 (both spatial and temporal plaquettes, 2²² tanh β < 1), Lean proves via a duplicate-lattice switching bijection and Klarner–Peierls cluster bounds that connected correlations of spatial plaquettes at Euclidean time separation t decay exponentially with a volume-uniform mass-gap lower bound m(β) = −log(2²² tanh β) > 0 independent of all four box dimensions, verified against the exact nonzero coupled 3-cube correlator.

## Rules for all of this

- **Count on the output side.** Parameters and predictions are always counted by what a theory lets you see, using [the definition in Lean](lean/EverythingIsALie/Foundations/Parameter.lean). Tested and future predictions are reported separately.
- **No tables in place of theorems.** If a hand-entered table is unavoidable for now, the result is marked "encoded", never "proved".
- **Statements before proofs.** Every new statement is reviewed before anyone tries to prove it. Most of this project's past mistakes were in what was stated, not in the proofs.
- **Smaller is better.** Prefer deleting to adding.
