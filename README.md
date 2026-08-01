# PhysicsFormalization 🚀

A formal verification library for fundamental physics written in **Lean 4** and supported by **Mathlib 4**. 

This project aims to formally define and prove core physical theorems, bridging the gap between theoretical models, experimental bounds (such as relativistic PPN metrics), and quantum mechanical frameworks.

---

## 📋 Overview

The workspace covers two main physical domains:

1. **General Relativity & Post-Newtonian Formalism (PPN)**
   * Formalization of the Parameterized Post-Newtonian (PPN) parameter space ($\gamma, \beta, \alpha_1, \alpha_2$).
   * Proof of Local Lorentz Invariance (LLI) under General Relativity ($\alpha_1 = 0$)[cite: 4].
   * Orbital dynamics modeling anomalous node precession for satellite orbits ($\text{LAGEOS}$)[cite: 1, 2].
   * Experimental verification bounds based on the **SaToR-G** experiment (INAF/INFN), establishing strict constraint checks ($\vert{}\alpha_1\vert{} \le 2 \times 10^{-5}$).

2. **Quantum Mechanics & Hilbert Spaces**
   * Definitions of normalized quantum states in complex Hilbert spaces ($\Vert{}\psi\Vert{} = 1$).
   * Self-adjoint linear operators modeling physical observables ($\langle Ax, y \rangle = \langle x, Ay \rangle$)[cite: 5].
   * Formal proof of the **Reality Theorem of Expectation Values**: $\text{Im}(\langle \psi, A\psi \rangle) = 0$[cite: 5].

---

## 🗂️ Project Structure

```text
PhysicsFormalization/
├── Physics/
│   ├── GeneralRelativity/
│   │   ├── PPN/
│   │   │   └── Basic.lean        # PPN parameters definition and GR LLI proof
│   │   ├── Dynamics/
│   │   │   └── Orbital.lean      # Orbital elements and LLI-induced precession
│   │   └── Experiments/
│   │       └── SatorG.lean       # Experimental bounds and compatibility proofs
│   └── QuantumMechanics/
│       └── Basic.lean            # Quantum states, observables, and expectation values
├── Physics.lean                  # Library entry point
├── lakefile.lean                 # Lake build configuration
└── lean-toolchain               # Lean 4 toolchain specification