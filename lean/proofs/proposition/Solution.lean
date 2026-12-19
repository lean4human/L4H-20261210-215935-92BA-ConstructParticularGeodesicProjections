import Mathlib
import Target

theorem wishpool_solution : wishpool_target_prop := by
  dsimp only [wishpool_target_prop]
  constructor
  · intro e j
    constructor <;> ring
  · intro e j w0 z0 a b hh hf
    refine ⟨fun t => a - b ^ 2 / 2 * t, fun _ => b, ?_, ?_, ?_, ?_, ?_⟩
    · ring
    · ring
    · ring
    · rfl
    · intro t
      refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
      · have h1 : HasDerivAt (fun s : ℝ => w0 + b * s) (0 + b * 1) t :=
          (hasDerivAt_const t w0).add ((hasDerivAt_id t).const_mul b)
        simpa using h1
      · have h1 : HasDerivAt (fun s : ℝ => z0 + (a + w0 * b) * s + b ^ 2 / 4 * (s * s))
            (0 + (a + w0 * b) * 1 + b ^ 2 / 4 * (1 * t + t * 1)) t :=
          ((hasDerivAt_const t z0).add ((hasDerivAt_id t).const_mul (a + w0 * b))).add
            (((hasDerivAt_id t).mul (hasDerivAt_id t)).const_mul (b ^ 2 / 4))
        have heq : 0 + (a + w0 * b) * 1 + b ^ 2 / 4 * (1 * t + t * 1) =
            (a - b ^ 2 / 2 * t) + (w0 + b * t) * b := by ring
        rwa [heq] at h1
      · have h1 : HasDerivAt (fun s : ℝ => a - b ^ 2 / 2 * s) (0 - b ^ 2 / 2 * 1) t :=
          (hasDerivAt_const t a).sub ((hasDerivAt_id t).const_mul (b ^ 2 / 2))
        have heq : 0 - b ^ 2 / 2 * 1 = -(b ^ 2 / 2) := by ring
        rwa [heq] at h1
      · exact hasDerivAt_const t b
      · rw [← hh]
        ring
      · rw [← hf]
        ring
