import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Physics.GeneralRelativity.PPN.Basic

namespace Physics.GeneralRelativity.Dynamics

open Physics.GeneralRelativity.PPN

structure OrbitalElements where
  a   : ℝ
  e   : ℝ
  inc : ℝ
  Ω   : ℝ
  a_pos   : a > 0
  e_valid : 0 ≤ e ∧ e < 1

noncomputable def LLI_node_precession (p : PPNParameters) (elem : OrbitalElements) (w k_geom : ℝ) : ℝ :=
  p.α₁ * w * k_geom / (1 - elem.e ^ 2)

theorem node_precession_zero_under_LLI 
    (p : PPNParameters) 
    (hLLI : SatisfiesLLI p) 
    (elem : OrbitalElements) 
    (w k_geom : ℝ) : 
    LLI_node_precession p elem w k_geom = 0 := by
  unfold LLI_node_precession SatisfiesLLI at *
  rw [hLLI]
  ring

theorem GR_has_no_anomalous_node_drift (elem : OrbitalElements) (w k_geom : ℝ) :
    LLI_node_precession gr elem w k_geom = 0 := by
  apply node_precession_zero_under_LLI
  exact GR_satisfies_LLI

end Physics.GeneralRelativity.Dynamics