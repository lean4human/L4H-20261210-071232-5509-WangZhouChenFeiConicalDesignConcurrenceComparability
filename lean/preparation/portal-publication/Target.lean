import Mathlib

open Matrix
open scoped BigOperators CStarAlgebra ComplexOrder MatrixOrder

def ConicalConcurrence.swap (d : ℕ) : Matrix (Fin d × Fin d) (Fin d × Fin d) ℂ :=
  (1 : Matrix (Fin d × Fin d) (Fin d × Fin d) ℂ).submatrix id Prod.swap

structure ConicalConcurrence.Design (d m : ℕ) where
  E : Fin m → Matrix (Fin d) (Fin d) ℂ
  alpha : ℝ
  beta : ℝ
  positive : ∀ i, (E i).PosSemidef
  beta_pos : 0 < beta
  beta_le_alpha : beta ≤ alpha
  tensor_identity : ∑ i, Matrix.kronecker (E i) (E i) =
    (alpha : ℂ) • (1 : Matrix (Fin d × Fin d) (Fin d × Fin d) ℂ) +
      (beta : ℂ) • ConicalConcurrence.swap d

def ConicalConcurrence.DensityState (d : ℕ) :=
  {rho : CStarMatrix (Fin d × Fin d) (Fin d × Fin d) ℂ //
    0 ≤ rho ∧ Matrix.trace rho = 1}

def ConicalConcurrence.correlation {d m : ℕ} (E : ConicalConcurrence.Design d m)
    (rho : Matrix (Fin d × Fin d) (Fin d × Fin d) ℂ) : Matrix (Fin m) (Fin m) ℂ :=
  fun i j => Matrix.trace (rho * Matrix.kronecker (E.E i) (E.E j))

noncomputable def ConicalConcurrence.traceNorm {m : ℕ} (A : Matrix (Fin m) (Fin m) ℂ) : ℝ :=
  open MatrixOrder in
  RCLike.re (CFC.sqrt (Aᴴ * A)).trace

noncomputable def ConicalConcurrence.dimensionFactor (d : ℕ) : ℝ :=
  Real.sqrt (2 / ((d : ℝ) * ((d : ℝ) - 1)))

noncomputable def ConicalConcurrence.bound {d m : ℕ} (E : ConicalConcurrence.Design d m)
    (rho : Matrix (Fin d × Fin d) (Fin d × Fin d) ℂ) : ℝ :=
  ConicalConcurrence.dimensionFactor d *
    (ConicalConcurrence.traceNorm (ConicalConcurrence.correlation E rho) - E.alpha - E.beta) / E.beta

/-- Each pair of designs admits a single weak ordering valid for every density state. -/
def wishpool_target_prop : Prop :=
  ∀ d : ℕ, 2 ≤ d → ∀ m n : ℕ,
    ∀ (E : ConicalConcurrence.Design d m) (G : ConicalConcurrence.Design d n),
      (∀ rho : ConicalConcurrence.DensityState d,
        ConicalConcurrence.bound E (CStarMatrix.ofMatrix.symm rho.val) ≥
          ConicalConcurrence.bound G (CStarMatrix.ofMatrix.symm rho.val)) ∨
      (∀ rho : ConicalConcurrence.DensityState d,
        ConicalConcurrence.bound G (CStarMatrix.ofMatrix.symm rho.val) ≥
          ConicalConcurrence.bound E (CStarMatrix.ofMatrix.symm rho.val))
