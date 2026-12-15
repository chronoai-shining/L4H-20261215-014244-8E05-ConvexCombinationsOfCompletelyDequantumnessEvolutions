import Mathlib

open scoped BigOperators ComplexOrder MatrixOrder in
def wishpool_target_prop : Prop :=
  let QubitMatrix := Matrix (Fin 2) (Fin 2) ℂ
  let Channel := QubitMatrix →ₗ[ℂ] QubitMatrix
  let Evolution := ℝ → Channel
  let isCPTP := fun (channel : Channel) =>
    (∀ (n : ℕ) (X : Matrix (Fin 2 × Fin n) (Fin 2 × Fin n) ℂ),
      X.PosSemidef →
        Matrix.PosSemidef (fun i j : Fin 2 × Fin n =>
          ∑ a : Fin 2, ∑ b : Fin 2, ∑ c : Fin n, ∑ d : Fin n,
            channel (Matrix.single a b 1) i.1 j.1 *
              Matrix.single c d (1 : ℂ) i.2 j.2 * X (a, c) (b, d))) ∧
    (∀ X : QubitMatrix, Matrix.trace (channel X) = Matrix.trace X)
  let isEnsemble := fun (n : ℕ) (weights : Fin n → ℝ) (states : Fin n → QubitMatrix) =>
    (∀ i, 0 ≤ weights i) ∧ (∑ i, weights i) = 1 ∧
      ∀ i, Matrix.PosSemidef (states i) ∧ Matrix.trace (states i) = 1
  let quantumness := fun (n : ℕ) (weights : Fin n → ℝ) (states : Fin n → QubitMatrix) =>
    -(∑ i : Fin n, ∑ j : Fin n,
      (weights i * weights j) *
        (Matrix.trace ((states i * states j - states j * states i) ^ 2)).re)
  let completelyDequantumness := fun (evolution : Evolution) =>
    (∀ t : ℝ, 0 ≤ t → isCPTP (evolution t)) ∧
      ∀ (n : ℕ) (weights : Fin n → ℝ) (states : Fin n → QubitMatrix),
        isEnsemble n weights states →
          ∀ t : ℝ, 0 ≤ t →
            ∃ d : ℝ,
              HasDerivWithinAt (fun u : ℝ =>
                quantumness n weights (fun i => evolution u (states i)))
                d (Set.Ici (0 : ℝ)) t ∧ d ≤ 0
  ∀ (Λ Φ : Evolution) (α : ℝ), 0 ≤ α → α ≤ 1 →
    completelyDequantumness Λ → completelyDequantumness Φ →
      completelyDequantumness
        (fun t => Complex.ofReal α • Λ t + Complex.ofReal (1 - α) • Φ t)
