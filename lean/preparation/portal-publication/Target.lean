import Mathlib.Algebra.Lie.Classical
import Mathlib.Algebra.Lie.DirectSum
import Mathlib.Algebra.Lie.Semisimple.Basic
import Mathlib.FieldTheory.IsAlgClosed.Basic

open DirectSum

local instance (priority := 100) {k V : Type} [Field k] [AddCommGroup V] [Module k V] :
    LieRing (Module.End k V) :=
  LieRing.ofAssociativeRing

/-- An evolution algebra has a commutative bilinear product and a natural basis. -/
def KMVConjecture5.IsEvolutionAlgebra {k V : Type}
    [Field k] [AddCommGroup V] [Module k V] (μ : V →ₗ[k] V →ₗ[k] V) : Prop :=
  (∀ x y, μ x y = μ y x) ∧
    ∃ (ι : Type) (b : Module.Basis ι k V), ∀ i j, i ≠ j → μ (b i) (b j) = 0

/-- The linear derivations of the bilinear product, with the commutator bracket. -/
def KMVConjecture5.derivations {k V : Type} [Field k] [AddCommGroup V] [Module k V]
    (μ : V →ₗ[k] V →ₗ[k] V) : LieSubalgebra k (Module.End k V) where
  carrier := {D | ∀ x y, D (μ x y) = μ (D x) y + μ x (D y)}
  zero_mem' := by
    intro x y
    simp
  add_mem' := by
    intro D₁ D₂ h₁ h₂ x y
    simp only [Set.mem_ofPred_eq] at h₁ h₂
    simp only [LinearMap.add_apply, map_add, h₁, h₂]
    abel
  smul_mem' := by
    intro c D h x y
    simp only [Set.mem_ofPred_eq] at h
    simp only [LinearMap.smul_apply, map_smul, h, smul_add]
  lie_mem' := by
    intro D₁ D₂ h₁ h₂ x y
    simp only [Set.mem_ofPred_eq] at h₁ h₂
    simp only [Ring.lie_def, LinearMap.sub_apply, Module.End.mul_apply, map_sub, h₁, h₂, map_add]
    abel

/-- Kaygorodov–Martín González–Viruel, arXiv:2610.22248v1, §2.3, Conjecture 5. -/
def wishpool_target_prop : Prop :=
  ∀ (k : Type) [Field k] [IsAlgClosed k] [CharZero k]
    (V : Type) [AddCommGroup V] [Module k V] [FiniteDimensional k V]
    (μ : V →ₗ[k] V →ₗ[k] V),
    KMVConjecture5.IsEvolutionAlgebra μ →
    LieAlgebra.IsSemisimple k (KMVConjecture5.derivations μ) →
    ∃ (r : ℕ) (m : Fin r → ℕ), (∀ i, 3 ≤ m i) ∧
      Nonempty
        (KMVConjecture5.derivations μ ≃ₗ⁅k⁆
          ⨁ i : Fin r, LieAlgebra.Orthogonal.so (Fin (m i)) k)
