import Mathlib

/-- A natural number has a divisor strictly between n and twice n. -/
def erdos450HasDivisor (n m : ℕ) : Prop :=
  ∃ d : ℕ, n < d ∧ d < 2 * n ∧ d ∣ m

/-- The least common multiple of all the allowed divisors. -/
def erdos450CommonPeriod (n : ℕ) : ℕ :=
  (Finset.Ioo n (2 * n)).lcm id

/-- Count qualifying residues from zero through one less than the period. -/
noncomputable def erdos450PeriodCount (n : ℕ) : ℕ := by
  classical
  exact ((Finset.range (erdos450CommonPeriod n)).filter (erdos450HasDivisor n)).card

/-- Count qualifying integers in the open window. -/
noncomputable def erdos450WindowCount (n x y : ℕ) : ℕ := by
  classical
  exact ((Finset.Ioo x (x + y)).filter (erdos450HasDivisor n)).card

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 2 ≤ n →
    ∀ ε : ℝ, 0 < ε →
      ((∃ Y : ℕ, ∀ y : ℕ, Y ≤ y → ∀ x : ℕ,
          (erdos450WindowCount n x y : ℝ) ≤ ε * (y : ℝ)) ↔
        (erdos450PeriodCount n : ℝ) / (erdos450CommonPeriod n : ℝ) < ε)
