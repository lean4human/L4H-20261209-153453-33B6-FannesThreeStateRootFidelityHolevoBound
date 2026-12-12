-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Quantum.Divergence.FannesRootFidelityHolevo

theorem wishpool_solution : wishpool_target_prop := by
  simpa only [wishpool_target_prop, FannesThreeState.holevo, FannesThreeState.entropy,
    FannesThreeState.rootFidelityMatrix, FannesThreeState.traceNorm,
    D5.S3.Quantum.Divergence.FannesRootFidelityHolevo.claim,
    D5.S3.Quantum.Divergence.FannesRootFidelityHolevo.holevo,
    D5.S3.Quantum.Divergence.FannesRootFidelityHolevo.rootFidelityMatrix,
    D5.S3.Quantum.Foundation.FiniteTraceDistance.traceNorm] using
      D5.S3.Quantum.Divergence.FannesRootFidelityHolevo.result
