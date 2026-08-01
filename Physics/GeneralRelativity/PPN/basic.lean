import Mathlib.Data.Real.Basic
set_option linter.dupNamespace false

namespace Physics.GeneralRelativity.PPN

structure PPNParameters where
  γ  : ℝ
  β  : ℝ
  α₁ : ℝ
  α₂ : ℝ

/-- La Relatività Generale (RG) come punto nello spazio PPN -/
def gr : PPNParameters := {
  γ  := 1,
  β  := 1,
  α₁ := 0,
  α₂ := 0
}

def SatisfiesLLI (p : PPNParameters) : Prop :=
  p.α₁ = 0

theorem GR_satisfies_LLI : SatisfiesLLI gr := by
  unfold SatisfiesLLI gr
  rfl

end Physics.GeneralRelativity.PPN