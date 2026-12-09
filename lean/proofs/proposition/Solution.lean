-- trureturing-ref: 837f9c718ae0607cf45876459311ba4677717d22
import Target
import D5.S3.Combinatorics.Graph.Domination.LeeLiuThreeRowIntegerDomination

open D5.S3.Combinatorics.Graph.Domination

private theorem leeLiuTwoDominating_eq (m n : ℕ) (f : Fin m × Fin n → ℕ) :
    leeLiuTwoDominating m n f = LeeLiuThreeRowIntegerDomination.IsTwoDominating m n f := by
  unfold leeLiuTwoDominating LeeLiuThreeRowIntegerDomination.IsTwoDominating
  refine propext (and_congr_right fun _ => forall_congr' fun v => ?_)
  apply Iff.of_eq
  refine congrArg (fun s : Finset (Fin m × Fin n) => 2 ≤ f v + ∑ u ∈ s, f u) ?_
  ext u
  simp only [SimpleGraph.mem_neighborFinset]

theorem wishpool_solution : wishpool_target_prop := by
  intro n hn
  simpa only [leeLiuGammaTwo, LeeLiuThreeRowIntegerDomination.gamma2, leeLiuTwoDominating_eq]
    using LeeLiuThreeRowIntegerDomination.result n hn
