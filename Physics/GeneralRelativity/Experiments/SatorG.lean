import Mathlib.Data.Real.Basic
import Physics.GeneralRelativity.PPN.Basic
import Physics.GeneralRelativity.Dynamics.Orbital

namespace Physics.GeneralRelativity.Experiments

open Physics.GeneralRelativity.PPN
open Physics.GeneralRelativity.Dynamics

structure ExperimentalMeasurement where
  centralValue : ℝ
  uncertainty  : ℝ
  unc_pos      : uncertainty > 0

def SaToRG_α₁_Measurement : ExperimentalMeasurement := {
  centralValue := 0,
  uncertainty  := 2e-5,
  unc_pos      := by norm_num
}

def IsCompatibleWithExperiment (p : PPNParameters) (m : ExperimentalMeasurement) : Prop :=
  |p.α₁ - m.centralValue| ≤ m.uncertainty

theorem SaToRG_confirms_GeneralRelativity : 
    IsCompatibleWithExperiment gr SaToRG_α₁_Measurement := by
  unfold IsCompatibleWithExperiment gr SaToRG_α₁_Measurement
  simp
  norm_num

theorem SaToRG_excludes_theory (p : PPNParameters) (h_violation : |p.α₁| > 2e-5) :
    ¬ IsCompatibleWithExperiment p SaToRG_α₁_Measurement := by
  unfold IsCompatibleWithExperiment SaToRG_α₁_Measurement
  simp
  linarith

end Physics.GeneralRelativity.Experiments