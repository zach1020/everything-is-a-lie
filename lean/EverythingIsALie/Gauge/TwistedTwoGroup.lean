import EverythingIsALie.Gauge.GeneralizedTwoGroupAndNonInvertible

/-!
# Postnikov cochains with an action on the coefficients

A group acts on the abelian coefficient group by additive automorphisms. The action changes
the first term of each cochain differential. For the order-two group acting on `ℤ/4ℤ` by
negation, the normalized degree-three classes are detected by reduction modulo two.
-/

namespace EverythingIsALie.Gauge

/-- An action on the additive coefficient group, with group multiplication acting by
composition of additive automorphisms. -/
abbrev CoefficientAction (G A : Type*) [Group G] [AddCommGroup A] :=
  G →* Multiplicative (AddAut A)

section Differential

variable {G A : Type*} [Group G] [AddCommGroup A]

/-- The degree-two inhomogeneous coboundary with a coefficient action. -/
def twistedCoboundary2 (ρ : CoefficientAction G A) (η : G → G → A)
    (g h k : G) : A :=
  (ρ g).toAdd (η h k) - η (g * h) k + η g (h * k) - η g h

/-- The degree-three inhomogeneous coboundary with a coefficient action. -/
def twistedCoboundary3 (ρ : CoefficientAction G A) (β : G → G → G → A)
    (g h k l : G) : A :=
  (ρ g).toAdd (β h k l) - β (g * h) k l + β g (h * k) l - β g h (k * l) + β g h k

theorem twistedCoboundary3_coboundary2 (ρ : CoefficientAction G A) (η : G → G → A)
    (g h k l : G) : twistedCoboundary3 ρ (twistedCoboundary2 ρ η) g h k l = 0 := by
  simp only [twistedCoboundary3, twistedCoboundary2, map_add, map_sub, map_mul,
    toAdd_mul, AddAut.add_apply, mul_assoc]
  abel

theorem twistedCoboundary2_trivial (η : G → G → A) :
    twistedCoboundary2 (1 : CoefficientAction G A) η = coboundary2 η := rfl

theorem twistedCoboundary3_trivial_iff (β : G → G → G → A) :
    (∀ g h k l, twistedCoboundary3 (1 : CoefficientAction G A) β g h k l = 0) ↔
      Is3Cocycle β := Iff.rfl

/-- A normalized Postnikov cocycle for a specified coefficient action. -/
structure TwistedPostnikovCocycle (ρ : CoefficientAction G A) where
  toFun : G → G → G → A
  normalized : IsNormalized3Cocycle toFun
  cocycle : ∀ g h k l, twistedCoboundary3 ρ toFun g h k l = 0

/-- A degree-three coboundary may initially have an unnormalized primitive. -/
def IsTwistedCoboundary (ρ : CoefficientAction G A) (β : G → G → G → A) : Prop :=
  ∃ η : G → G → A, twistedCoboundary2 ρ η = β

theorem isTwistedCoboundary_iff_exists_normalized_primitive
    (ρ : CoefficientAction G A) {β : G → G → G → A} (hβ : IsNormalized3Cocycle β) :
    IsTwistedCoboundary ρ β ↔
      ∃ η : G → G → A, (∀ g, η 1 g = 0 ∧ η g 1 = 0) ∧ twistedCoboundary2 ρ η = β := by
  constructor
  · rintro ⟨η, rfl⟩
    have hleft (g : G) : η 1 g = η 1 1 := by
      exact sub_eq_zero.mp (by simpa [twistedCoboundary2] using hβ.1 1 g)
    have hright (g : G) : η g 1 = (ρ g).toAdd (η 1 1) := by
      symm
      exact sub_eq_zero.mp (by simpa [twistedCoboundary2] using hβ.2.2 g 1)
    refine ⟨fun a b => η a b - (ρ a).toAdd (η 1 1), fun g => ?_, ?_⟩
    · simp [hleft g, hright g]
    · funext g h k
      simp only [twistedCoboundary2, map_sub, map_mul, toAdd_mul, AddAut.add_apply]
      abel
  · rintro ⟨η, _, hη⟩
    exact ⟨η, hη⟩

end Differential

section NegationAction

local notation "C₂" => Multiplicative (ZMod 2)
local notation "s" => Multiplicative.ofAdd (1 : ZMod 2)

private theorem z2_cases (g : C₂) : g = 1 ∨ g = s := by
  change g.toAdd = 0 ∨ g.toAdd = 1
  generalize g.toAdd = z
  fin_cases z
  · exact Or.inl rfl
  · exact Or.inr rfl

private theorem z2_generator_sq : (s : C₂) * s = 1 := by decide

/-- The nonidentity element of the order-two group acts on `ℤ/4ℤ` by negation. -/
def z2NegationAction : CoefficientAction C₂ (ZMod 4) where
  toFun g := Multiplicative.ofAdd
    (if g = 1 then 0 else (LinearEquiv.neg ℤ : ZMod 4 ≃ₗ[ℤ] ZMod 4).toAddEquiv)
  map_one' := by simp
  map_mul' g h := by
    rcases z2_cases g with rfl | rfl <;> rcases z2_cases h with rfl | rfl <;>
      simp [z2_generator_sq]
    change 0 = (LinearEquiv.neg ℤ : ZMod 4 ≃ₗ[ℤ] ZMod 4).toAddEquiv +
      (LinearEquiv.neg ℤ : ZMod 4 ≃ₗ[ℤ] ZMod 4).toAddEquiv
    ext x
    simp [AddAut.add_apply]

@[simp] theorem z2NegationAction_generator (a : ZMod 4) :
    (z2NegationAction s).toAdd a = -a := by
  simp [z2NegationAction]

private def z2NormalizedCochain3 (a : ZMod 4) (g h k : C₂) : ZMod 4 :=
  if g = 1 ∨ h = 1 ∨ k = 1 then 0 else a

private def z2NormalizedCochain2 (a : ZMod 4) (g h : C₂) : ZMod 4 :=
  if g = 1 ∨ h = 1 then 0 else a

/-- A normalized cocycle taking value `a` on the triple of nonidentity elements. -/
def z2NegationPostnikov (a : ZMod 4) : TwistedPostnikovCocycle z2NegationAction where
  toFun := z2NormalizedCochain3 a
  normalized := ⟨fun _ _ => by simp [z2NormalizedCochain3],
    fun _ _ => by simp [z2NormalizedCochain3], fun _ _ => by simp [z2NormalizedCochain3]⟩
  cocycle g h k l := by
    rcases z2_cases g with rfl | rfl <;> rcases z2_cases h with rfl | rfl <;>
      rcases z2_cases k with rfl | rfl <;> rcases z2_cases l with rfl | rfl <;>
      simp [twistedCoboundary3, z2NormalizedCochain3, z2_generator_sq]

@[simp] theorem z2NegationPostnikov_eval (a : ZMod 4) :
    (z2NegationPostnikov a).toFun s s s = a := by
  simp [z2NegationPostnikov, z2NormalizedCochain3]

private theorem z2_normalized_cochain3_eq {β : C₂ → C₂ → C₂ → ZMod 4}
    (hβ : IsNormalized3Cocycle β) : β = z2NormalizedCochain3 (β s s s) := by
  funext g h k
  rcases z2_cases g with rfl | rfl <;> rcases z2_cases h with rfl | rfl <;>
    rcases z2_cases k with rfl | rfl <;>
    simp [z2NormalizedCochain3, hβ.1, hβ.2.1, hβ.2.2]

private theorem z2_normalized_coboundary2 (a : ZMod 4) :
    twistedCoboundary2 z2NegationAction (z2NormalizedCochain2 a) =
      z2NormalizedCochain3 (-a - a) := by
  funext g h k
  rcases z2_cases g with rfl | rfl <;> rcases z2_cases h with rfl | rfl <;>
    rcases z2_cases k with rfl | rfl <;>
    simp [twistedCoboundary2, z2NormalizedCochain2, z2NormalizedCochain3,
      z2_generator_sq]

/-- Reduction of coefficients modulo two. -/
def z4ReduceModTwo : ZMod 4 →+* ZMod 2 :=
  ZMod.castHom (by decide : 2 ∣ 4) (ZMod 2)

private theorem z4_exists_double_neg_iff (a : ZMod 4) :
    (∃ x : ZMod 4, -x - x = a) ↔ z4ReduceModTwo a = 0 := by
  revert a
  decide

/-- A normalized cochain for the negation action is a coboundary exactly when its
value on the triple of nonidentity elements reduces to zero modulo two. -/
theorem z2_negation_coboundary_iff {β : C₂ → C₂ → C₂ → ZMod 4}
    (hβ : IsNormalized3Cocycle β) :
    IsTwistedCoboundary z2NegationAction β ↔ z4ReduceModTwo (β s s s) = 0 := by
  constructor
  · intro hb
    obtain ⟨η, hη, heq⟩ :=
      (isTwistedCoboundary_iff_exists_normalized_primitive z2NegationAction hβ).mp hb
    apply (z4_exists_double_neg_iff _).mp
    refine ⟨η s s, ?_⟩
    have h := congrFun (congrFun (congrFun heq s) s) s
    simpa [twistedCoboundary2, z2_generator_sq, (hη s).1, (hη s).2] using h
  · intro hb
    obtain ⟨a, ha⟩ := (z4_exists_double_neg_iff _).mpr hb
    exact ⟨z2NormalizedCochain2 a, by
      rw [z2_normalized_coboundary2, ha, ← z2_normalized_cochain3_eq hβ]⟩

/-- Two normalized Postnikov cocycles for the negation action differ by a coboundary
exactly when their reductions at the triple of nonidentity elements agree. -/
theorem z2_negation_same_class_iff (β γ : TwistedPostnikovCocycle z2NegationAction) :
    IsTwistedCoboundary z2NegationAction (fun g h k => β.toFun g h k - γ.toFun g h k) ↔
      z4ReduceModTwo (β.toFun s s s) = z4ReduceModTwo (γ.toFun s s s) := by
  rw [z2_negation_coboundary_iff]
  · simp [map_sub, sub_eq_zero]
  · exact ⟨fun g h => by simp only [β.normalized.1, γ.normalized.1, sub_zero],
      fun g h => by simp only [β.normalized.2.1, γ.normalized.2.1, sub_zero],
      fun g h => by simp only [β.normalized.2.2, γ.normalized.2.2, sub_zero]⟩

/-- Cohomology identifies normalized cocycles whose difference is a twisted coboundary. -/
def z2NegationPostnikovSetoid : Setoid (TwistedPostnikovCocycle z2NegationAction) where
  r β γ := IsTwistedCoboundary z2NegationAction (fun g h k => β.toFun g h k - γ.toFun g h k)
  iseqv := {
    refl β := (z2_negation_same_class_iff β β).mpr rfl
    symm {β γ} h := (z2_negation_same_class_iff γ β).mpr
      ((z2_negation_same_class_iff β γ).mp h).symm
    trans {β γ δ} h₁ h₂ := (z2_negation_same_class_iff β δ).mpr
      (((z2_negation_same_class_iff β γ).mp h₁).trans ((z2_negation_same_class_iff γ δ).mp h₂)) }

private theorem z4_reduce_representative (x : ZMod 2) : z4ReduceModTwo (x.val : ZMod 4) = x := by
  revert x
  decide

/-- The degree-three cohomology classes for the negation action are in bijection
with `ℤ/2ℤ`, via reduction of the value at the triple of nonidentity elements. -/
def z2NegationPostnikovClassesEquiv :
    Quotient z2NegationPostnikovSetoid ≃ ZMod 2 where
  toFun := Quotient.lift (fun β => z4ReduceModTwo (β.toFun s s s))
    (fun β γ h => (z2_negation_same_class_iff β γ).mp h)
  invFun x := Quotient.mk _ (z2NegationPostnikov (x.val : ZMod 4))
  left_inv q := by
    refine Quotient.inductionOn q fun β => Quotient.sound ?_
    apply (z2_negation_same_class_iff _ _).mpr
    simp
  right_inv x := by
    change z4ReduceModTwo ((z2NegationPostnikov (x.val : ZMod 4)).toFun s s s) = x
    rw [z2NegationPostnikov_eval, z4_reduce_representative]

/-- The zero class is split and the cocycle with value one represents a distinct class. -/
theorem z2_negation_distinct_classes :
    IsTwistedCoboundary z2NegationAction (z2NegationPostnikov 0).toFun ∧
      ¬ IsTwistedCoboundary z2NegationAction (z2NegationPostnikov 1).toFun := by
  rw [z2_negation_coboundary_iff (z2NegationPostnikov 0).normalized,
    z2_negation_coboundary_iff (z2NegationPostnikov 1).normalized]
  simp

end NegationAction

end EverythingIsALie.Gauge
