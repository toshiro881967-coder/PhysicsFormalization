import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import Mathlib.Analysis.Calculus.Deriv.Basic
import Mathlib.Analysis.Calculus.FDeriv.Basic
import Mathlib.Analysis.Calculus.ContDiff.Basic

open Real

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]

/-- Struttura per un percorso ammissibile con condizioni al contorno fissate agli estremi t1 e t2 -/
structure AdmissiblePath (t1 t2 : ℝ) (q1 q2 : E) where
  toFun : ℝ → E
  smooth : ContDiff ℝ 2 toFun
  boundary_start : toFun t1 = q1
  boundary_end   : toFun t2 = q2

/-- Una variazione ammissibile η(t) che si annulla agli estremi t1 e t2 -/
structure Variation (t1 t2 : ℝ) where
  toFun : ℝ → E
  smooth : ContDiff ℝ 2 toFun
  zero_start : toFun t1 = 0
  zero_end   : toFun t2 = 0