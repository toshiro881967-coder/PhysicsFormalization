import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Analysis.Complex.Basic

namespace Physics.QuantumMechanics

open scoped InnerProductSpace

/- ========================================== -/
/- 1. STATI QUANTISTICI (VETTORI DI HILBERT) -/
/- ========================================== -/

structure QuantumState (H : Type*) [NormedAddCommGroup H] [InnerProductSpace ℂ H] where
  psi : H
  normalized : ‖psi‖ = 1

theorem state_norm_sq_eq_one {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H] 
    (ψ : QuantumState H) : ‖ψ.psi‖^2 = 1 := by
  rw [ψ.normalized]
  ring

/- ========================================== -/
/- 2. OSSERVABILI E OPERATORI HERMITIANI       -/
/- ========================================== -/

structure Observable (H : Type*) [NormedAddCommGroup H] [InnerProductSpace ℂ H] where
  op : H →L[ℂ] H
  self_adjoint : ∀ x y : H, ⟪op x, y⟫_ℂ = ⟪x, op y⟫_ℂ

/- ========================================== -/
/- 3. REGOLA DI BORN E VALORE ATTESO          -/
/- ========================================== -/

noncomputable def expectationValue {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H] 
    (A : Observable H) (ψ : QuantumState H) : ℂ :=
  ⟪ψ.psi, A.op ψ.psi⟫_ℂ

/-- 
  Teorema di Realtà: 
  Il valore atteso di qualsiasi osservabile fisica su uno stato quantistico è un numero reale.
-/
theorem expectationValue_is_real {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H] 
    (A : Observable H) (ψ : QuantumState H) :
    (expectationValue A ψ).im = 0 := by
  unfold expectationValue
  set z : ℂ := ⟪ψ.psi, A.op ψ.psi⟫_ℂ
  have h_herm : ⟪A.op ψ.psi, ψ.psi⟫_ℂ = z := A.self_adjoint ψ.psi ψ.psi
  -- Invertendo l'ordine degli argomenti (A.op ψ.psi) (ψ.psi), il LHS diventa (starRingEnd ℂ) z
  have h_symm : (starRingEnd ℂ) z = ⟪A.op ψ.psi, ψ.psi⟫_ℂ := by
    exact inner_conj_symm (A.op ψ.psi) (ψ.psi)
  rw [h_herm] at h_symm
  -- h_symm ora dice: starRingEnd ℂ z = z
  have h_im : ((starRingEnd ℂ) z).im = - z.im := rfl
  rw [h_symm] at h_im
  linarith

end Physics.QuantumMechanics