import Mathlib

open Finset PowerSeries

def Rule201RowsTarget.rule201 (l c r : Bool) : Bool :=
  Nat.testBit 201 (4 * l.toNat + 2 * c.toNat + r.toNat)

def Rule201RowsTarget.cell : ℕ → ℤ → Bool
  | 0, x => decide (x = 0)
  | n + 1, x => Rule201RowsTarget.rule201 (Rule201RowsTarget.cell n (x - 1)) (Rule201RowsTarget.cell n x) (Rule201RowsTarget.cell n (x + 1))

def Rule201RowsTarget.windowValue (b n : ℕ) : ℕ :=
  ∑ j ∈ range (2 * n + 1), (Rule201RowsTarget.cell n ((n : ℤ) - j)).toNat * b ^ j

def Rule201RowsTarget.decimalRepresentation (n : ℕ) : ℕ := Rule201RowsTarget.windowValue 2 n

def Rule201RowsTarget.binaryRepresentation (n : ℕ) : ℕ := Rule201RowsTarget.windowValue 10 n

def wishpool_target_prop : Prop :=
  (∀ n : ℕ, (Rule201RowsTarget.decimalRepresentation n : ℤ) =
      2 * 4 ^ n - ((n % 2 : ℕ) * 2 + (if 0 < n then 1 else 0) * 5 : ℤ) * 2 ^ (n - 1) - 1) ∧
  (∀ n : ℕ, 4 < n → (Rule201RowsTarget.decimalRepresentation n : ℤ) = 5 * Rule201RowsTarget.decimalRepresentation (n - 1)
      - 20 * Rule201RowsTarget.decimalRepresentation (n - 3) + 16 * Rule201RowsTarget.decimalRepresentation (n - 4)) ∧
  (PowerSeries.mk (fun n => (Rule201RowsTarget.decimalRepresentation n : ℤ)) *
      ((1 - X) * (1 - 2 * X) * (1 + 2 * X) * (1 - 4 * X)) =
      1 - 5 * X + 21 * X ^ 2 + 14 * X ^ 3 - 40 * X ^ 4) ∧
  (∀ n : ℕ, 4 < n → (Rule201RowsTarget.binaryRepresentation n : ℤ) = 101 * Rule201RowsTarget.binaryRepresentation (n - 1)
      - 10100 * Rule201RowsTarget.binaryRepresentation (n - 3) + 10000 * Rule201RowsTarget.binaryRepresentation (n - 4)) ∧
  (PowerSeries.mk (fun n => (Rule201RowsTarget.binaryRepresentation n : ℤ)) *
      ((1 - X) * (1 - 10 * X) * (1 + 10 * X) * (1 - 100 * X)) =
      1 - 101 * X + 10101 * X ^ 2 + 89910 * X ^ 3 - 101000 * X ^ 4)
