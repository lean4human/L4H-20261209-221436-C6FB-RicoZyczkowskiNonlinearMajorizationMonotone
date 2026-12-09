import Mathlib

open scoped BigOperators ComplexOrder MatrixOrder Matrix.Norms.L2Operator
open Matrix

/-- A blockwise probability vector as in Definition 1. -/
def RicoZyczkowskiNonlinearMonotone.IsPOVM {n d : ℕ}
    (P : Fin n → Matrix (Fin d) (Fin d) ℂ) : Prop :=
  (∀ i, (P i).PosSemidef) ∧ ∑ i, P i = 1

/-- Blockwise bistochasticity as in Definition 5. -/
def RicoZyczkowskiNonlinearMonotone.BlockBistoch {n d : ℕ}
    (B : Fin n → Fin n → Matrix (Fin d) (Fin d) ℂ) : Prop :=
  2 ≤ d ∧ (∀ i j, (B i j).PosSemidef) ∧
  (∀ i, ∑ j, B i j = 1) ∧ (∀ j, ∑ i, B i j = 1)

/-- The blockwise product of Definition 3 and Eq. (20). -/
def RicoZyczkowskiNonlinearMonotone.IsBlockProduct {n d : ℕ}
    (B : Fin n → Fin n → Matrix (Fin d) (Fin d) ℂ)
    (P Q : Fin n → Matrix (Fin d) (Fin d) ℂ) : Prop :=
  ∀ i, Q i = ∑ j, CFC.sqrt (P j) * B i j * CFC.sqrt (P j)

/-- The Hilbert–Schmidt norm used in Eq. (C.1). -/
noncomputable def RicoZyczkowskiNonlinearMonotone.hs {d : ℕ}
    (A : Matrix (Fin d) (Fin d) ℂ) : ℝ :=
  Real.sqrt (Complex.re (Matrix.trace (Aᴴ * A)))

/-- Conjecture 1 of arXiv:2308.05835v2, Appendix C.1. -/
def wishpool_target_prop : Prop :=
  ∀ (n d : ℕ) (P Q : Fin n → Matrix (Fin d) (Fin d) ℂ)
    (B : Fin n → Fin n → Matrix (Fin d) (Fin d) ℂ),
    RicoZyczkowskiNonlinearMonotone.IsPOVM P →
    RicoZyczkowskiNonlinearMonotone.IsPOVM Q →
    RicoZyczkowskiNonlinearMonotone.BlockBistoch B →
    RicoZyczkowskiNonlinearMonotone.IsBlockProduct B P Q →
    ∀ σ : Equiv.Perm (Fin n), ∃ π : Equiv.Perm (Fin n),
      ∀ k : ℕ, 1 ≤ k → k ≤ n →
        RicoZyczkowskiNonlinearMonotone.hs
          (∑ i with i.val < k, (P (π i) - (1 / n : ℂ) • (1 : Matrix (Fin d) (Fin d) ℂ))) ≥
        RicoZyczkowskiNonlinearMonotone.hs
          (∑ i with i.val < k, (Q (σ i) - (1 / n : ℂ) • (1 : Matrix (Fin d) (Fin d) ℂ)))
