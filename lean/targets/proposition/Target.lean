import Mathlib

/-- Decimal digits in most significant first order. -/
def A359482.D (x : ℕ) : List ℕ := if x = 0 then [0] else (Nat.digits 10 x).reverse

/-- The sum occurs as a contiguous block of the concatenated decimal digits. -/
def A359482.Legal (x y : ℕ) : Prop :=
  (A359482.D (x + y)).IsInfix (A359482.D x ++ A359482.D y)

/-- The least positive unused legal successor. -/
noncomputable def A359482.next (x : ℕ) (used : Finset ℕ) : ℕ :=
  sInf {y | 0 < y ∧ y ∉ used ∧ A359482.Legal x y}

/-- The current term and the finite set of terms already used. -/
noncomputable def A359482.state : ℕ → ℕ × Finset ℕ
  | 0 => (1, {1})
  | k + 1 =>
      let y := A359482.next (A359482.state k).1 (A359482.state k).2
      (y, insert y (A359482.state k).2)

/-- The OEIS sequence with its first term at index one. -/
noncomputable def A359482.seq (n : ℕ) : ℕ := (A359482.state (n - 1)).1

/-- Every positive integer occurs at a positive index of A359482. -/
def wishpool_target_prop : Prop :=
  ∀ m : ℕ, 0 < m → ∃ n : ℕ, 1 ≤ n ∧ A359482.seq n = m
