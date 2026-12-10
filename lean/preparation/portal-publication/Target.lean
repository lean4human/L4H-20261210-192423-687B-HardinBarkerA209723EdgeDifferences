import Mathlib

/-- The clockwise signed integer differences of the square [a b; c d]
are pairwise distinct. Entries are coerced to integers before subtraction. -/
def hardinBarkerA209723DistinctClockwise (a b c d : Fin 3) : Prop :=
  [((b.val : ℤ) - (a.val : ℤ)),
   ((d.val : ℤ) - (b.val : ℤ)),
   ((c.val : ℤ) - (d.val : ℤ)),
   ((a.val : ℤ) - (c.val : ℤ))].Pairwise (· ≠ ·)

/-- Every consecutive 2 by 2 subblock satisfies the source condition. -/
def hardinBarkerA209723IsSourceArray {n : ℕ} (X : (Matrix (Fin (n + 1)) (Fin 5) (Fin 3))) : Prop :=
  ∀ (i : Fin n) (j : Fin 4),
    hardinBarkerA209723DistinctClockwise (X i.castSucc j.castSucc) (X i.castSucc j.succ)
      (X i.succ j.castSucc) (X i.succ j.succ)

/-- One quarter of the raw array count in ℚ; the source domain is n ≥ 1. -/
noncomputable def hardinBarkerA209723Count (n : ℕ) : ℚ :=
  (Nat.card {X : (Matrix (Fin (n + 1)) (Fin 5) (Fin 3)) // hardinBarkerA209723IsSourceArray X} : ℚ) / 4

/-- The ordinary generating series starts at index 1 with coefficient zero at degree zero. -/
def hardinBarkerA209723IsSourceSeries (A : PowerSeries ℚ) : Prop :=
  PowerSeries.coeff 0 A = 0 ∧
    ∀ n : ℕ, 1 ≤ n → PowerSeries.coeff n A = hardinBarkerA209723Count n

/-- The parity formulas, empirical recurrence, and formal generating function
in OEIS A209723 FORMULA. Even indices are 2(m+1), odd indices are 2m+1,
and recurrence indices are m+4. The formal denominator has degree-zero coefficient 1.
Existence of the source series is asserted rather than assumed. -/
def wishpool_target_prop : Prop :=
  (∀ m : ℕ, hardinBarkerA209723Count (2 * (m + 1)) = 3 * (2 : ℚ) ^ m + 4) ∧
  (∀ m : ℕ, hardinBarkerA209723Count (2 * m + 1) = (2 : ℚ) ^ (m + 1) + 4) ∧
  (∀ m : ℕ, hardinBarkerA209723Count (m + 4) = hardinBarkerA209723Count (m + 3) + 2 * hardinBarkerA209723Count (m + 2) - 2 * hardinBarkerA209723Count (m + 1)) ∧
  (∃ A : PowerSeries ℚ, hardinBarkerA209723IsSourceSeries A) ∧
  (∀ A : PowerSeries ℚ, hardinBarkerA209723IsSourceSeries A →
    A * ((1 - PowerSeries.X) * (1 - 2 * PowerSeries.X ^ 2)) =
      PowerSeries.X * (6 + PowerSeries.X - 11 * PowerSeries.X ^ 2))
