-- trureturing-ref: 319003fd4fb142c40fd66dcc33ac1295944461b1
import Target
import D5.S3.Combinatorics.Graph.Saturation.ClebschSequenceSeparation

theorem wishpool_solution : wishpool_target_prop := by
  obtain ⟨G, hMaximal, hD3, hNotD4⟩ :=
    D5.S3.Combinatorics.Graph.Saturation.ClebschSequenceSeparation.luczak_polcyn_reiher_conjecture_5_3
  exact ⟨Fin 16, G, inferInstance, hMaximal, hD3, hNotD4⟩
