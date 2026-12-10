import Mathlib

def wishpool_target_prop : Prop :=
  let h0 (w _z p1 p2 : ℝ) : ℝ :=
    p1 * p2 + w * p2 ^ 2 / 2
  let f0 (w z p1 p2 : ℝ) : ℝ :=
    (-(p1 ^ 2) - 2 * w * p1 * p2 + (z - w ^ 2) * p2 ^ 2) / 2
  (∀ e j : ℝ,
    h0 0 (e ^ 2 + 2 * j) e 1 = e ∧ f0 0 (e ^ 2 + 2 * j) e 1 = j) ∧
  ∀ (e j w0 z0 a b : ℝ),
    h0 w0 z0 a b = e → f0 w0 z0 a b = j →
    let wAt : ℝ → ℝ := fun t => w0 + b * t
    let zAt : ℝ → ℝ := fun t => z0 + (a + w0 * b) * t + b ^ 2 / 4 * (t * t)
    ∃ p1At p2At : ℝ → ℝ,
      wAt 0 = w0 ∧ zAt 0 = z0 ∧ p1At 0 = a ∧ p2At 0 = b ∧
      ∀ t : ℝ,
        HasDerivAt wAt (p2At t) t ∧
        HasDerivAt zAt (p1At t + wAt t * p2At t) t ∧
        HasDerivAt p1At (-(p2At t ^ 2 / 2)) t ∧
        HasDerivAt p2At 0 t ∧
        h0 (wAt t) (zAt t) (p1At t) (p2At t) = e ∧
        f0 (wAt t) (zAt t) (p1At t) (p2At t) = j
