import Mathlib.Data.Nat.GCD.Basic

def sycamoreWindow (a : ℕ → ℕ) (n : ℕ) : Prop :=
  ∃ i : Fin 4,
    (∀ j : Fin 4, j ≠ i → Nat.Coprime (a (n + i.val)) (a (n + j.val))) ∧
    ∀ j k : Fin 4, j ≠ i → k ≠ i → j ≠ k →
      ¬ Nat.Coprime (a (n + j.val)) (a (n + k.val))

def sycamoreValid (a : ℕ → ℕ) : Prop :=
  (∀ n : ℕ, 0 < a n) ∧ Function.Injective a ∧ ∀ n : ℕ, sycamoreWindow a n

def sycamoreFirst (a : ℕ → ℕ) : Prop :=
  sycamoreValid a ∧
    ∀ b : ℕ → ℕ, sycamoreValid b → b ≠ a →
      ∃ n : ℕ, (∀ m : ℕ, m < n → a m = b m) ∧ a n < b n

def wishpool_target_prop : Prop :=
  ∃ a : ℕ → ℕ, sycamoreFirst a ∧ ∀ x : ℕ, 0 < x → ∃ n : ℕ, a n = x
