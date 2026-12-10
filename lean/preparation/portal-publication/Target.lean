import Mathlib.Data.Nat.ModEq
import Mathlib.RingTheory.PowerSeries.Exp
import Mathlib.RingTheory.PowerSeries.Substitution

/-- Compositional iteration with the identity series at iteration zero. -/
noncomputable def A396806.iterate (A : PowerSeries ℚ) : ℕ → PowerSeries ℚ
  | 0 => PowerSeries.X
  | k + 1 => A.subst (A396806.iterate A k)

/-- The factorial-normalized coefficients of the A396806 series are congruent to their positive indices modulo six. -/
def wishpool_target_prop : Prop :=
  ∀ A : PowerSeries ℚ, PowerSeries.constantCoeff A = 0 →
    A = PowerSeries.X * (PowerSeries.exp ℚ).subst (A396806.iterate A 6) →
    ∀ n : ℕ, 1 ≤ n →
      ∃ a : ℕ, (n.factorial : ℚ) * PowerSeries.coeff n A = (a : ℚ) ∧ Nat.ModEq 6 a n
