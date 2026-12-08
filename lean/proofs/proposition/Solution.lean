-- trureturing-ref: 6a8f937d37846efcc7c664305f7b5038f5239c57
import Target
import D5.S3.Combinatorics.Graph.SpectralBounds.SchmidtTuraProblem84

theorem wishpool_solution : wishpool_target_prop := by
  intro V _ _ G _ hThreshold
  exact ThresholdDistance.problem84 G (Or.inr hThreshold)
