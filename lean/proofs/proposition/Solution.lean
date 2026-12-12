-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Quantum.Divergence.FannesRootFidelityHolevo

open D5.S3.Quantum.Divergence.FannesRootFidelityHolevo
  (claim result holevo rootFidelityMatrix) in
theorem wishpool_solution : wishpool_target_prop := by
  intro d ρ p hρ hp hsum
  have upstreamClaim := result
  unfold claim at upstreamClaim
  have bound := upstreamClaim d ρ p hρ hp hsum
  have holevo_eq : holevo p ρ = FannesThreeState.holevo p ρ := by
    simp only [holevo, FannesThreeState.holevo, FannesThreeState.entropy]
  have matrix_eq : rootFidelityMatrix p ρ = FannesThreeState.rootFidelityMatrix p ρ := by
    apply Matrix.ext
    intro i j
    simp only [rootFidelityMatrix, FannesThreeState.rootFidelityMatrix,
      D5.S3.Quantum.Foundation.FiniteTraceDistance.traceNorm, FannesThreeState.traceNorm]
  rw [holevo_eq, matrix_eq] at bound
  simpa only [FannesThreeState.entropy] using bound
