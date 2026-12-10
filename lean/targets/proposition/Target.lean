import Mathlib

open scoped BigOperators

/-- Complementary sequences on positive indices, with auxiliary values at zero. -/
structure FokkinkJoshiAntiRecurrence.Source
    (k : ℕ) (a : Fin k → ℕ) (A B : ℕ → ℕ) : Prop where
  zeroA : A 0 = 0
  zeroB : B 0 = 0
  monoA : StrictMono A
  monoB : StrictMono B
  partition : ∀ x : ℕ, 0 < x →
    ((∃ n : ℕ, 0 < n ∧ A n = x) ↔ ¬ ∃ m : ℕ, 0 < m ∧ B m = x)
  recurrence : ∀ n : ℕ, A (n + 1) = ∑ j : Fin k, a j * B (k * n + j.val + 1)

def FokkinkJoshiAntiRecurrence.trace (k : ℕ) (a : Fin k → ℕ) : ℕ :=
  ∑ j, a j

def FokkinkJoshiAntiRecurrence.slope (k : ℕ) (a : Fin k → ℕ) : ℕ :=
  k * FokkinkJoshiAntiRecurrence.trace k a + 1

def FokkinkJoshiAntiRecurrence.discrepancy
    (k : ℕ) (a : Fin k → ℕ) (A : ℕ → ℕ) (n : ℕ) : ℤ :=
  (A n : ℤ) - (FokkinkJoshiAntiRecurrence.slope k a : ℤ) * n

/-- Digits of the standard expansion, most significant first. -/
def FokkinkJoshiAntiRecurrence.digits
    (base : ℕ) (hbase : 0 < base) (n : ℕ) : List (Fin base) :=
  (Nat.digits base n).reverse.map fun d => ⟨d % base, Nat.mod_lt d hbase⟩

/-- A finite deterministic machine with an integer output for each state. -/
def FokkinkJoshiAntiRecurrence.Automatic (base : ℕ) (f : ℕ → ℤ) : Prop :=
  ∃ hbase : 0 < base, ∃ Q : Type, ∃ _ : Fintype Q,
    ∃ machine : DFA (Fin base) Q, ∃ output : Q → ℤ,
      ∀ n : ℕ, 0 < n →
        output (machine.evalFrom machine.start
          (FokkinkJoshiAntiRecurrence.digits base hbase n)) = f n

/-- Fokkink and Joshi, arXiv:2506.13337v1, Conjecture 4. -/
def wishpool_target_prop : Prop :=
  ∀ (k : ℕ) (a : Fin k → ℕ), 1 < k → (∀ j, 0 < a j) →
    ∃ A B : ℕ → ℕ, FokkinkJoshiAntiRecurrence.Source k a A B ∧
      (∀ A' B', FokkinkJoshiAntiRecurrence.Source k a A' B' → A' = A ∧ B' = B) ∧
      FokkinkJoshiAntiRecurrence.Automatic (FokkinkJoshiAntiRecurrence.trace k a)
        (FokkinkJoshiAntiRecurrence.discrepancy k a A)
