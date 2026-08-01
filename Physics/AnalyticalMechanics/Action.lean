import Physics.AnalyticalMechanics.Variation
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import Mathlib.Analysis.Normed.Group.Basic
import Mathlib.Analysis.Calculus.Deriv.Basic

open Real
open MeasureTheory

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]

/-- Tipo della Lagrangiana generale -/
def Lagrangian (E : Type*) := E → E → ℝ → ℝ

/-- Il Funzionale d'Azione S tipizzato sullo spazio vettoriale E con forzatura del tipo di arrivo -/
noncomputable def action (t1 t2 : ℝ) (q : ℝ → E) (L : Lagrangian E) : ℝ :=
  ∫ t in t1..t2, (L (q t) (deriv q t) t : ℝ)

/-- La prima variazione dell'Azione δS(q, η) valutata a ε = 0 -/
noncomputable def actionVariation (t1 t2 : ℝ) (q : ℝ → E) (L : Lagrangian E)
    (η : Variation (E := E) t1 t2) : ℝ :=
  deriv (fun ε => action t1 t2 (fun t => q t + ε • (η.toFun t : E)) L) (0 : ℝ)

/-- Definizione di Traiettoria Stazionaria (Principio di Hamilton) -/
def IsStationaryPath (t1 t2 : ℝ) (q : ℝ → E) (L : Lagrangian E) : Prop :=
  ∀ (η : Variation (E := E) t1 t2), actionVariation t1 t2 q L η = 0