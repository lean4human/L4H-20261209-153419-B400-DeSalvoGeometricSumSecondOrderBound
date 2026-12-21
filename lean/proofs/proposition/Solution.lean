-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Analytic.PowerSeries.GeometricSum.Correction

open PowerSeries
open D5.S3.Analytic.PowerSeries.GeometricSum
open D5.S3.Analytic.PowerSeries.GeometricSum.Approximation

private theorem deSalvoGeomLaw_eq (w : ℝ) :
    DeSalvoGeometricSum.geomLaw w = Approximation.geomLaw w := by
  ext n
  rw [DeSalvoGeometricSum.geomLaw, Approximation.geomLaw, coeff_mk, coeff_C_mul,
    Approximation.geom, coeff_mk, mul_comm]

theorem wishpool_solution : wishpool_target_prop := by
  intro c y hc hy0 hy1
  have hpointwise := Correction.result
  unfold Correction.claim at hpointwise
  obtain ⟨_, hcorrected, _⟩ := hpointwise c hc y hy0 hy1
  have hbound := hcorrected.trans (min_le_left _ _)
  simpa [DeSalvoGeometricSum.tv, Approximation.tv, map_sub,
    DeSalvoGeometricSum.countLaw, Approximation.countLaw, deSalvoGeomLaw_eq,
    DeSalvoGeometricSum.nb, Approximation.nb,
    DeSalvoGeometricSum.mean, Approximation.mean,
    DeSalvoGeometricSum.spread, Approximation.spread,
    DeSalvoGeometricSum.shiftedNB, Approximation.shiftedNB,
    DeSalvoGeometricSum.correction, Approximation.correction] using hbound
