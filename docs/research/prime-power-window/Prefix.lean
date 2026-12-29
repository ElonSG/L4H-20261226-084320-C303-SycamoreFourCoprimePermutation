import Greedy

namespace FourCoprime

/-- Zero-based prefix, ending at OEIS position 103. The checks below use the
entries only as proposed values. Every greedy choice is checked separately. -/
def data : Array ℕ := #[
1, 2, 4, 6, 5, 8, 12, 14, 11, 10, 16, 18, 7, 20, 15, 24,
13, 3, 9, 21, 17, 27, 30, 33, 19, 22, 36, 26, 23, 28, 32, 34,
25, 38, 42, 44, 29, 40, 46, 48, 31, 50, 45, 35, 37, 55, 60, 65,
41, 39, 52, 54, 43, 56, 58, 62, 47, 64, 66, 68, 49, 51, 72, 57,
53, 63, 69, 75, 59, 78, 70, 74, 61, 76, 80, 82, 67, 84, 86, 88,
71, 90, 92, 94, 73, 96, 98, 100, 79, 102, 85, 105, 83, 95, 110, 114,
89, 99, 81, 87, 91, 93, 108
]

def entry (n : ℕ) : ℕ := data[n]!

instance candidateDecidable (n : ℕ) (prev : Fin n → ℕ) (x : ℕ) :
    Decidable (Candidate n prev x) := by
  unfold Candidate Compatible
  infer_instance

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
private theorem entry_certificate : ∀ i : Fin 103,
    Candidate i.val (fun j => entry j.val) (entry i.val) ∧
      ∀ x : Fin (entry i.val), ¬ Candidate i.val (fun j => entry j.val) x.val := by
  decide +kernel

theorem prefix_agrees (n : ℕ) (hn : n < 103) : seq n = entry n := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    by_cases small : n < 4
    · interval_cases n <;> rw [start (by decide)] <;> decide
    have hc := entry_certificate ⟨n, hn⟩
    change Candidate n (fun j => entry j.val) (entry n) ∧
      (∀ x : Fin (entry n), ¬ Candidate n (fun j => entry j.val) x.val) at hc
    have hpast : (fun j : Fin n => seq j.val) = (fun j : Fin n => entry j.val) := by
      funext j
      exact ih j.val j.isLt (j.isLt.trans hn)
    have hu : seq n ≤ entry n := greedy (by omega) (by rw [hpast]; exact hc.1)
    apply hu.antisymm
    by_contra! hlt
    have hs := selected n
    rw [hpast] at hs
    exact hc.2 ⟨seq n, hlt⟩ hs

end FourCoprime
