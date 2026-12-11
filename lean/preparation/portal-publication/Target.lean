import Mathlib

def wishpool_target_prop : Prop :=
  ∀ (H : Type) [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H],
    let spectralPower : (H →L[ℂ] H) → ℝ → (H →L[ℂ] H) :=
      fun T p => cfc (fun x : ℝ => Real.rpow x p) T
    let positive : (H →L[ℂ] H) → Prop :=
      fun T => IsSelfAdjoint T ∧ ∀ x : H, 0 ≤ (inner ℂ (T x) x).re
    let spectralGeometricMean : (H →L[ℂ] H) → (H →L[ℂ] H) → ℝ → (H →L[ℂ] H) :=
      fun A B k =>
        let half := spectralPower A (1 / 2)
        let inverseHalf := spectralPower A (-1 / 2)
        let weightedGeometricMean := inverseHalf * spectralPower (half * B * half) k * inverseHalf
        let S := spectralPower weightedGeometricMean (1 / 2)
        S * spectralPower A (2 * (1 - k)) * S
    ∀ (A B : H →L[ℂ] H) (k q : ℝ),
      positive A → IsUnit A → positive B → IsUnit B →
      0 < k → k ≤ 1 / 2 → 2 * k < q → q < 1 →
      positive (1 - spectralGeometricMean A B k) →
      positive (1 - spectralGeometricMean (spectralPower A q) (spectralPower B q) k)
