-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Arith.SumInConcatenation

open D5.S3.Arith

private theorem a359482_next_eq (x : ℕ) (used : Finset ℕ) :
    A359482.next x used = SumInConcatenation.next x used := by
  rfl

private theorem a359482_state_eq (k : ℕ) :
    A359482.state k = SumInConcatenation.state k := by
  induction k with
  | zero => rfl
  | succ k ih =>
      simp only [A359482.state, SumInConcatenation.state, ih, a359482_next_eq]

private theorem a359482_seq_eq (n : ℕ) :
    A359482.seq n = SumInConcatenation.seq n :=
  congrArg Prod.fst (a359482_state_eq (n - 1))

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  unfold wishpool_target_prop at h
  apply SumInConcatenation.not_positive_permutation
  intro m hm
  obtain ⟨n, hn, he⟩ := h m hm
  exact ⟨n, hn, (a359482_seq_eq n).symm.trans he⟩
