import Mathlib.RingTheory.RootsOfUnity.Complex
import EverythingIsALie.Lie.LensSpaceDiracEtaZ16

/-!
# Abel Dirac spectral asymmetry on homogeneous five-dimensional lens spaces

The cyclic quotient acts by the same rotation on each complex coordinate of the sphere.
The spin lift and the auxiliary phase each have `m`th power `-1`, so their combined action
on harmonic spinors has `m`th power `1`. The spectral series uses the dimensions of its
fixed spaces. Its Abel limit is the average of the nonidentity equivariant terms.
-/

namespace EverythingIsALie.Lie

open Filter
open scoped Topology

/-- Multiplicity in the cyclic quotient, given by the dimension of the fixed space. -/
noncomputable def homogeneousLensSpace5DMultiplicity (s : Bool) {ζ : ℂ} (hζ : ζ ≠ 0) (u : ℂ)
    (k : ℕ) : ℕ :=
  Module.finrank ℂ (LinearMap.ker (harmAction s hζ u k - 1))

/-- The combined spin lift and phase action factors through the cyclic group of order `m`. -/
theorem homogeneousLensSpace5D_action_pow {m : ℕ} {ζ u : ℂ} (hζ : ζ ≠ 0)
    (hζm : ζ ^ m = -1) (hum : u ^ m = -1) (s : Bool) (k : ℕ) :
    harmAction s hζ u k ^ m = 1 := by
  rw [harmAction_pow, hum]
  have hlift (z : ℂ) (hz : z = -1) (hz0 : z ≠ 0) : harmAction s hz0 (-1) k = 1 := by
    subst z
    exact harmAction_neg_one s k
  exact hlift _ hζm _

/-- The finite average of nonidentity equivariant generating functions. -/
noncomputable def homogeneousLensSpace5DGeneratingFn (m : ℕ) (ζ u : ℂ) (t : ℝ) : ℂ :=
  (m : ℂ)⁻¹ * ∑ j ∈ Finset.Ico 1 m, eqAsymTerm (ζ ^ j) (u ^ j) t

/-- The Abel series for the difference of the two projected Dirac multiplicities. -/
noncomputable def homogeneousLensSpace5DAbelSeries {ζ : ℂ} (hζ : ζ ≠ 0) (u : ℂ)
    (t : ℝ) : ℂ :=
  ∑' k : ℕ, ((homogeneousLensSpace5DMultiplicity false hζ u k : ℂ) -
    homogeneousLensSpace5DMultiplicity true hζ u k) * (t : ℂ) ^ k

private theorem phase_ne_zero {ζ : ℂ} (hζ : ‖ζ‖ = 1) : ζ ≠ 0 :=
  norm_ne_zero_iff.mp (hζ.symm ▸ one_ne_zero)

/-- The projected series is the cyclic average of the equivariant series. The identity
contribution vanishes because the two harmonic spinor spaces have equal dimensions. -/
theorem hasSum_homogeneousLensSpace5D {m : ℕ} (hm : 0 < m) {ζ u : ℂ}
    (hζ : ‖ζ‖ = 1) (hζm : ζ ^ m = -1) (hum : u ^ m = -1) {t : ℝ} (ht : |t| < 1) :
    HasSum (fun k : ℕ =>
      ((homogeneousLensSpace5DMultiplicity false (phase_ne_zero hζ) u k : ℂ) -
        homogeneousLensSpace5DMultiplicity true (phase_ne_zero hζ) u k) *
          (t : ℂ) ^ k) (homogeneousLensSpace5DGeneratingFn m ζ u t) := by
  have hζ0 : ζ ≠ 0 := phase_ne_zero hζ
  have heach (j : ℕ) := hasSum_equivariant_asymmetry (ζ := ζ ^ j)
    (by rw [norm_pow, hζ, one_pow]) (u ^ j) ht
  have hsum := (hasSum_sum (s := Finset.Ico 1 m) fun j _ => heach j).mul_left (m : ℂ)⁻¹
  refine hsum.congr_fun fun k => ?_
  simp only [homogeneousLensSpace5DMultiplicity]
  rw [finrank_invariant_eq_reynolds_trace hm _
      (homogeneousLensSpace5D_action_pow hζ0 hζm hum false k),
    finrank_invariant_eq_reynolds_trace hm _
      (homogeneousLensSpace5D_action_pow hζ0 hζm hum true k), ← mul_sub,
    ← Finset.sum_sub_distrib, Finset.sum_range_eq_add_Ico _ hm,
    pow_zero, pow_zero, LinearMap.trace_one, LinearMap.trace_one,
    finrank_harmSpinor, finrank_harmSpinor, sub_self, zero_add, mul_assoc,
    Finset.sum_mul]
  apply congrArg ((m : ℂ)⁻¹ * ·)
  exact Finset.sum_congr rfl fun j _ => by rw [harmAction_pow, harmAction_pow]

/-- A free simultaneous rotation gives an Abel limit with no singular nonidentity terms. -/
theorem homogeneousLensSpace5D_abel_limit {m : ℕ} (hm : 2 ≤ m) {ζ u : ℂ}
    (hζ : ‖ζ‖ = 1) (hζm : ζ ^ m = -1) (hum : u ^ m = -1)
    (hprimitive : IsPrimitiveRoot (ζ ^ 2) m) :
    Tendsto (homogeneousLensSpace5DAbelSeries (phase_ne_zero hζ) u)
      (𝓝[<] (1 : ℝ))
      (𝓝 ((m : ℂ)⁻¹ * ∑ j ∈ Finset.Ico 1 m, eqAsymTerm (ζ ^ j) (u ^ j) 1)) := by
  have hEq : homogeneousLensSpace5DAbelSeries (phase_ne_zero hζ) u
      =ᶠ[𝓝[<] (1 : ℝ)] homogeneousLensSpace5DGeneratingFn m ζ u := by
    have hpos : ∀ᶠ t : ℝ in 𝓝[<] (1 : ℝ), 0 < t :=
      (eventually_gt_nhds (show (0 : ℝ) < 1 by norm_num)).filter_mono nhdsWithin_le_nhds
    filter_upwards [hpos, self_mem_nhdsWithin] with t ht0 ht1
    exact (hasSum_homogeneousLensSpace5D (by omega) hζ hζm hum
      (abs_lt.mpr ⟨by linarith, ht1⟩)).tsum_eq
  rw [tendsto_congr' hEq]
  have hterm (j : ℕ) (hj : j ∈ Finset.Ico 1 m) :
      ContinuousAt (eqAsymTerm (ζ ^ j) (u ^ j)) (1 : ℝ) := by
    have hpow : (ζ ^ j) ^ 2 ≠ 1 := by
      rw [← pow_mul, Nat.mul_comm, pow_mul]
      exact hprimitive.pow_ne_one_of_pos_of_lt (by have := (Finset.mem_Ico.mp hj).1; omega)
        (Finset.mem_Ico.mp hj).2
    have hnegpow : ((ζ ^ j)⁻¹) ^ 2 ≠ 1 := by
      rw [inv_pow]
      exact fun h => hpow (inv_eq_one.mp h)
    unfold eqAsymTerm
    apply ContinuousAt.div
    · fun_prop
    · fun_prop
    · simpa using mul_ne_zero (pow_ne_zero 3 (sub_ne_zero.mpr hpow.symm))
        (pow_ne_zero 3 (sub_ne_zero.mpr hnegpow.symm))
  exact (tendsto_finsetSum _ fun j hj => (hterm j hj).tendsto.mono_left
    nhdsWithin_le_nhds).const_mul _

/-- The phase for the spin lift of the simultaneous rotation by `2π/m`. -/
noncomputable def homogeneousLensSpace5DHalfAngle (m : ℕ) : ℂ :=
  Complex.exp ((Real.pi / (m : ℂ)) * Complex.I)

/-- The canonical lift and any odd power of it provide compatible phases at every positive order. -/
theorem homogeneousLensSpace5D_canonical_phases {m q : ℕ} (hm : 0 < m) (hq : Odd q) :
    let ζ := homogeneousLensSpace5DHalfAngle m
    ‖ζ‖ = 1 ∧ ζ ^ m = -1 ∧ (ζ ^ q) ^ m = -1 ∧ IsPrimitiveRoot (ζ ^ 2) m := by
  dsimp only
  have hm0 : (m : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr hm.ne'
  have hpow : homogeneousLensSpace5DHalfAngle m ^ m = -1 := by
    rw [homogeneousLensSpace5DHalfAngle, ← Complex.exp_nat_mul,
      show (m : ℂ) * (Real.pi / (m : ℂ) * Complex.I) = Real.pi * Complex.I by
        field_simp,
      Complex.exp_pi_mul_I]
  refine ⟨?_, hpow, ?_, ?_⟩
  · simpa only [homogeneousLensSpace5DHalfAngle, Complex.ofReal_div, Complex.ofReal_natCast]
      using Complex.norm_exp_ofReal_mul_I (Real.pi / (m : ℝ))
  · rw [← pow_mul, Nat.mul_comm, pow_mul, hpow, hq.neg_one_pow]
  · rw [homogeneousLensSpace5DHalfAngle, ← Complex.exp_nat_mul,
      Nat.cast_ofNat,
      show (2 : ℂ) * (Real.pi / (m : ℂ) * Complex.I) = 2 * Real.pi * Complex.I / (m : ℂ) by ring]
    exact Complex.isPrimitiveRoot_exp m hm.ne'

/-- Order two with the auxiliary phase `i` recovers the value `-1/8` on `ℝℙ⁵`. -/
theorem homogeneousLensSpace5D_rp5_abel_limit :
    Tendsto (homogeneousLensSpace5DAbelSeries Complex.I_ne_zero Complex.I)
      (𝓝[<] (1 : ℝ)) (𝓝 (-(1 / 8 : ℂ))) := by
  have hlim := homogeneousLensSpace5D_abel_limit (m := 2) (ζ := Complex.I) (u := Complex.I)
    (by omega) Complex.norm_I Complex.I_sq Complex.I_sq
    (by rw [Complex.I_sq]; exact IsPrimitiveRoot.neg_one 0 (by norm_num))
  have hvalue : (2 : ℂ)⁻¹ * ∑ j ∈ Finset.Ico 1 2,
      eqAsymTerm (Complex.I ^ j) (Complex.I ^ j) 1 = -(1 / 8 : ℂ) := by
    rw [show Finset.Ico 1 2 = {1} by decide, Finset.sum_singleton, pow_one, eqAsymTerm,
      Complex.I_sq, Complex.inv_I, neg_sq, Complex.I_sq]
    norm_num [pow_succ, Complex.I_mul_I]
    ring_nf
    norm_num [Complex.I_sq, Complex.I_mul_I]
  simpa only [Nat.cast_ofNat, hvalue] using hlim

end EverythingIsALie.Lie
