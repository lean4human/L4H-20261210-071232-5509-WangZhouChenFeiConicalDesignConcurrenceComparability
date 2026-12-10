-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Quantum.Entanglement.ConicalDesignConcurrenceComparability

open D5.S3.Quantum.Entanglement.ConicalDesignConcurrenceComparability

theorem wishpool_solution : wishpool_target_prop := by
  intro d hd m n E G
  let E' : Design d m :=
    ⟨E.E, E.alpha, E.beta, E.positive, E.beta_pos, E.beta_le_alpha, E.tensor_identity⟩
  let G' : Design d n :=
    ⟨G.E, G.alpha, G.beta, G.positive, G.beta_pos, G.beta_le_alpha, G.tensor_identity⟩
  exact result d hd m n E' G'
