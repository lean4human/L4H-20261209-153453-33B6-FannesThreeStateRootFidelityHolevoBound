import Mathlib

open BigOperators Classical Matrix in
open scoped ComplexOrder MatrixOrder in

/-- The trace norm, given by the trace of the positive square root of `Aᴴ * A`. -/
noncomputable def FannesThreeState.traceNorm {m n R : Type*} [Fintype m] [Fintype n] [RCLike R]
    (A : Matrix m n R) : ℝ :=
  open MatrixOrder in
  RCLike.re (CFC.sqrt (Aᴴ * A)).trace

open Matrix
open scoped BigOperators ComplexOrder MatrixOrder Matrix.Norms.L2Operator CStarAlgebra

/-- Von Neumann entropy on a finite density matrix, with zero contribution on its kernel. -/
noncomputable def FannesThreeState.entropy {n : Type*} [Fintype n] [DecidableEq n]
    (A : Matrix n n ℂ) : ℝ :=
  -(Matrix.trace (A * CFC.log A)).re

/-- The Holevo quantity in Eq. (2). -/
noncomputable def FannesThreeState.holevo {n : Type*} [Fintype n] [DecidableEq n]
    (p : Fin 3 → ℝ) (ρ : Fin 3 → Matrix n n ℂ) : ℝ :=
  FannesThreeState.entropy (∑ i, (p i : ℂ) • ρ i) -
    ∑ i, p i * FannesThreeState.entropy (ρ i)

/-- The weighted matrix of root fidelities in Eq. (16). -/
noncomputable def FannesThreeState.rootFidelityMatrix {n : Type*} [Fintype n] [DecidableEq n]
    (p : Fin 3 → ℝ) (ρ : Fin 3 → Matrix n n ℂ) : Matrix (Fin 3) (Fin 3) ℂ :=
  fun i j =>
    ((Real.sqrt (p i * p j) *
      FannesThreeState.traceNorm (CFC.sqrt (ρ i) * CFC.sqrt (ρ j)) : ℝ) : ℂ)

/-- Fannes, de Melo, Roga and Życzkowski, arXiv:1104.2271v1, Conjecture 1. -/
def wishpool_target_prop : Prop :=
  ∀ (d : ℕ) (ρ : Fin 3 → Matrix (Fin d) (Fin d) ℂ) (p : Fin 3 → ℝ),
    (∀ i, (ρ i).PosSemidef ∧ (ρ i).trace = 1) →
    (∀ i, 0 ≤ p i) →
    (∑ i, p i) = 1 →
    FannesThreeState.holevo p ρ ≤ FannesThreeState.entropy (FannesThreeState.rootFidelityMatrix p ρ)
