-- trureturing-ref: 60e05b8f00446405fcf3d4251896a4c004852ef7
import Target
import D5.S1.Recurrence.AntiRecurrenceAutomaticity

open scoped BigOperators
open D5.S1.Recurrence

private theorem fokkinkJoshiSourceIff
    (k : ℕ) (a : Fin k → ℕ) (A B : ℕ → ℕ) :
    FokkinkJoshiAntiRecurrence.Source k a A B ↔
      AntiRecurrenceAutomaticity.Source k a A B := by
  constructor
  · rintro ⟨zeroA, zeroB, monoA, monoB, partition, recurrence⟩
    exact ⟨zeroA, zeroB, monoA, monoB, partition, recurrence⟩
  · rintro ⟨zeroA, zeroB, monoA, monoB, partition, recurrence⟩
    exact ⟨zeroA, zeroB, monoA, monoB, partition, recurrence⟩

theorem wishpool_solution : wishpool_target_prop := by
  intro k a hk ha
  obtain ⟨A, B, source, unique, automatic⟩ :=
    AntiRecurrenceAutomaticity.result k a hk ha
  have htrace : k ≤ FokkinkJoshiAntiRecurrence.trace k a := by
    calc
      k = ∑ _j : Fin k, 1 := by simp
      _ ≤ FokkinkJoshiAntiRecurrence.trace k a :=
        Finset.sum_le_sum (fun j _ => ha j)
  have hbase : 0 < FokkinkJoshiAntiRecurrence.trace k a := by omega
  refine ⟨A, B, (fokkinkJoshiSourceIff k a A B).mpr source, ?_, ?_⟩
  · intro A' B' hsource
    exact unique A' B' ((fokkinkJoshiSourceIff k a A' B').mp hsource)
  · unfold AntiRecurrenceAutomaticity.Automatic at automatic
    obtain ⟨Q, finiteStates, machine, computes⟩ := automatic
    refine ⟨hbase, Q, finiteStates, machine.toDFA, machine.output, ?_⟩
    intro n _
    exact computes n
