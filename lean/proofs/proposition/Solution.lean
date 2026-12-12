-- trureturing-ref: 837f9c718ae0607cf45876459311ba4677717d22
import Target
import D5.S3.Arith.PisanoLegendre.AndoyoPrimeFiberRefutation

open D5.S3.Arith.AndoyoPisanoSetCollision
open D5.S3.Arith.PisanoLegendre.AndoyoPrimeFiberRefutation

private theorem recurrence_agrees (a b : ℤ) :
    ∀ n : ℕ, AndoyoPisano.F a b n = F a b n
  | 0 => rfl
  | 1 => rfl
  | n + 2 => by
    rw [AndoyoPisano.F, F, recurrence_agrees a b (n + 1), recurrence_agrees a b n]

private theorem balance_agrees (p : ℕ) (hp : p.Prime) (a b : ℤ) :
    AndoyoPisano.K p hp a b = K p hp a b := by
  have period_agrees : AndoyoPisano.pi p a b = pi p a b := by
    simp only [AndoyoPisano.pi, pi, AndoyoPisano.ScalarPeriod, ScalarPeriod, recurrence_agrees]
  have count_agrees (s : ℤ) : AndoyoPisano.signCount p hp a b s = signCount p hp a b s := by
    unfold AndoyoPisano.signCount signCount
    rw [period_agrees]
    apply congrArg Finset.card
    apply Finset.filter_congr
    intro n _
    rw [recurrence_agrees]
  simp only [AndoyoPisano.K, K, count_agrees]

/-- Transfer the upstream refutation of Question 5.2 to the publication target. -/
theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  apply D5.S3.Arith.PisanoLegendre.AndoyoPrimeFiberRefutation.result
  intro a b hSeed k hk
  have attained : k ∈ AndoyoPisano.chi a b := by
    simpa only [AndoyoPisano.chi, chi, balance_agrees] using hk
  simpa only [AndoyoPisano.fiber, fiber, balance_agrees] using h a b hSeed k attained
