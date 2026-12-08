-- trureturing-ref: 5946c2135a8058501e3e5253290a7f766ae1443c
import Target
import D5.S3.Arith.Abundancy.StrongPseudoperfectDensity

open Filter
open scoped Topology

private theorem q43Count_le_upstream (X : ℕ) :
    q43Count X ≤ D5.S3.Arith.Abundancy.StrongPseudoperfectDensity.spCount X := by
  classical
  unfold q43Count D5.S3.Arith.Abundancy.StrongPseudoperfectDensity.spCount
  apply Finset.card_le_card
  intro n hn
  obtain ⟨hinterval, hstrong⟩ := Finset.mem_filter.mp hn
  exact Finset.mem_filter.mpr ⟨hinterval, hstrong.1, hstrong.2.2⟩

private theorem q43_zero_density :
    Tendsto (fun X : ℕ => (q43Count X : ℝ) / X) atTop (𝓝 0) := by
  refine squeeze_zero (fun X => by positivity) ?_
    D5.S3.Arith.Abundancy.StrongPseudoperfectDensity.result
  intro X
  apply div_le_div_of_nonneg_right _ (by positivity)
  exact_mod_cast q43Count_le_upstream X

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  rintro ⟨δ, hδ, hlimit⟩
  exact (ne_of_gt hδ) (tendsto_nhds_unique hlimit q43_zero_density)
