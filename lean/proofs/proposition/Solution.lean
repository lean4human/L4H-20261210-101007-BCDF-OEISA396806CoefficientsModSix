-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S1.Recurrence.Residue.IterateExponentialModSix

open D5.S1.Recurrence.Residue.IntegralEGFComposition (eCoeff)
open D5.S1.Recurrence.Residue.IterateExponentialParity (AK aK A_equation fixed_unique)
open D5.S1.Recurrence.Residue.QuarticEGFFixedPoint (encode eCoeff_encode iterateComp)

theorem wishpool_solution : wishpool_target_prop := by
  intro A hzero hA n hn
  change A = PowerSeries.X * (PowerSeries.exp ℚ).subst (iterateComp A 6) at hA
  have hFixed := A_equation 6
  have hEq : A = AK 6 := fixed_unique 6 hzero hFixed.1 hA hFixed.2
  rw [hEq]
  refine ⟨aK 6 n, ?_, D5.S1.Recurrence.Residue.IterateExponentialModSix.result n hn⟩
  change eCoeff (encode (fun m => (aK 6 m : ℚ))) n = (aK 6 n : ℚ)
  exact eCoeff_encode _ _
