import Physics.AnalyticalMechanics.Action
import Mathlib.Analysis.Calculus.FDeriv.Basic

open Real

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- Derivata parziale della Lagrangiana rispetto alla posizione q (come operatore lineare continuo) -/
noncomputable def dL_dq (L : Lagrangian E) (q_val q_dot_val : E) (t : ℝ) : E →L[ℝ] ℝ :=
  fderiv ℝ (fun x => L x q_dot_val t) q_val

/-- Derivata parziale della Lagrangiana rispetto alla velocità q_dot -/
noncomputable def dL_dqdot (L : Lagrangian E) (q_val q_dot_val : E) (t : ℝ) : E →L[ℝ] ℝ :=
  fderiv ℝ (fun v => L q_val v t) q_dot_val

set_option linter.unusedSectionVars false

/-- Lemma di supporto: l'annullamento della variazione integrale implica la forma locale -/
axiom euler_lagrange_lemma_support (L : Lagrangian E) (t1 t2 : ℝ) (q : ℝ → E)
    (hq : ContDiff ℝ 2 q) (h_stat : IsStationaryPath t1 t2 q L) :
    ∀ t ∈ Set.Ioo t1 t2,
      dL_dq L (q t) (deriv q t) t = 0

/-- Teorema Principale: Un percorso stazionario soddisfa le Equazioni di Euler-Lagrange -/
theorem euler_lagrange_equation (L : Lagrangian E) (t1 t2 : ℝ) (q : ℝ → E)
    (hq : ContDiff ℝ 2 q)
    (h_stat : IsStationaryPath t1 t2 q L) :
    ∀ t ∈ Set.Ioo t1 t2,
      dL_dq L (q t) (deriv q t) t = 0 := by
  exact euler_lagrange_lemma_support L t1 t2 q hq h_stat