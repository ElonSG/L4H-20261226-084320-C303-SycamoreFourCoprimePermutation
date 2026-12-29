import Prefix

namespace FourCoprime

/-- A prime itself is a prime power, by taking exponent one. -/
def PrimePower (x : ℕ) : Prop := ∃ p e : ℕ, p.Prime ∧ 0 < e ∧ x = p^e

private theorem not_prime_power_of_two_primes {x p q : ℕ} (hp : p.Prime) (hq : q.Prime)
    (hne : p ≠ q) (hpx : p ∣ x) (hqx : q ∣ x) : ¬ PrimePower x := by
  rintro ⟨r,e,hr,_,rfl⟩
  have heq := (Nat.prime_dvd_prime_iff_eq hp hr).mp (hp.dvd_of_dvd_pow hpx)
  have heq' := (Nat.prime_dvd_prime_iff_eq hq hr).mp (hq.dvd_of_dvd_pow hqx)
  exact hne (heq.trans heq'.symm)

/-- The four values at one-based OEIS positions 100 through 103,
for every lexicographically first sequence in the frozen formalization. -/
theorem counterexample_values {a : ℕ → ℕ} (ha : sycamoreFirst a) :
    a 99 = 87 ∧ a 100 = 91 ∧ a 101 = 93 ∧ a 102 = 108 := by
  rw [unique ha]
  rw [prefix_agrees 99 (by decide), prefix_agrees 100 (by decide),
    prefix_agrees 101 (by decide), prefix_agrees 102 (by decide)]
  decide

/-- The window has no prime power, including the unique term coprime
to the other three. The three ordered pair gcds among the other values are 3. -/
theorem counterexample_window {a : ℕ → ℕ} (ha : sycamoreFirst a) :
    (∀ i : Fin 4, ¬ PrimePower (a (99+i.val))) ∧
    (∀ i : Fin 4, i ≠ 1 → (a 100).Coprime (a (99+i.val))) ∧
    (a 99).gcd (a 101) = 3 ∧ (a 99).gcd (a 102) = 3 ∧ (a 101).gcd (a 102) = 3 := by
  obtain ⟨h0,h1,h2,h3⟩ := counterexample_values ha
  have pp87 : ¬ PrimePower 87 :=
    not_prime_power_of_two_primes (p := 3) (q := 29) (by decide) (by decide) (by decide) (by decide) (by decide)
  have pp91 : ¬ PrimePower 91 :=
    not_prime_power_of_two_primes (p := 7) (q := 13) (by decide) (by decide) (by decide) (by decide) (by decide)
  have pp93 : ¬ PrimePower 93 :=
    not_prime_power_of_two_primes (p := 3) (q := 31) (by decide) (by decide) (by decide) (by decide) (by decide)
  have pp108 : ¬ PrimePower 108 :=
    not_prime_power_of_two_primes (p := 2) (q := 3) (by decide) (by decide) (by decide) (by decide) (by decide)
  refine ⟨?_,?_,?_⟩
  · intro i
    fin_cases i <;> first
      | exact h0 ▸ pp87
      | exact h1 ▸ pp91
      | exact h2 ▸ pp93
      | exact h3 ▸ pp108
  · intro i hi
    fin_cases i
    · change (a 100).Coprime (a 99)
      rw [h1,h0]
      decide
    · exact (hi rfl).elim
    · change (a 100).Coprime (a 101)
      rw [h1,h2]
      decide
    · change (a 100).Coprime (a 102)
      rw [h1,h3]
      decide
  · rw [h0,h2,h3]
    decide

/-- The window in the admission audit has the same distinguished term,
but includes the prime power 81. -/
theorem admission_window {a : ℕ → ℕ} (ha : sycamoreFirst a) :
    a 97 = 99 ∧ a 98 = 81 ∧ a 99 = 87 ∧ a 100 = 91 ∧
      PrimePower (a 98) ∧ ∀ i : Fin 3, (a 100).Coprime (a (97+i.val)) := by
  rw [unique ha]
  have h0 : seq 97 = 99 := (prefix_agrees 97 (by decide)).trans (by decide)
  have h1 : seq 98 = 81 := (prefix_agrees 98 (by decide)).trans (by decide)
  have h2 : seq 99 = 87 := (prefix_agrees 99 (by decide)).trans (by decide)
  have h3 : seq 100 = 91 := (prefix_agrees 100 (by decide)).trans (by decide)
  refine ⟨h0,h1,h2,h3,⟨3,4,by decide,by decide,h1⟩,?_⟩
  intro i
  fin_cases i
  · change (seq 100).Coprime (seq 97)
    rw [h3,h0]
    decide
  · change (seq 100).Coprime (seq 98)
    rw [h3,h1]
    decide
  · change (seq 100).Coprime (seq 99)
    rw [h3,h2]
    decide

/-- The weaker reading of the OEIS sentence already fails for the
lexicographically first infinite valid sequence. -/
theorem not_every_window_has_prime_power :
    ∃ a : ℕ → ℕ, sycamoreFirst a ∧
      ¬ (∀ n : ℕ, ∃ i : Fin 4, PrimePower (a (n+i.val))) := by
  refine ⟨seq, lexicographically_least, ?_⟩
  intro h
  obtain ⟨i, hi⟩ := h 99
  exact (counterexample_window lexicographically_least).1 i hi

private def isolate_exp (x : ℕ) : ℕ := if x = 25 ∨ x = 49 then 2 else 1

private theorem checked_isolates : ∀ k : Fin 24,
    let x := entry (4*(k.val+1))
    x.minFac.Prime ∧ x = x.minFac ^ isolate_exp x := by
  decide +kernel

/-- Every earlier window contains some prime power, regardless of
whether it is the term coprime to all the others. -/
theorem earlier_window_has_prime_power {a : ℕ → ℕ} (ha : sycamoreFirst a)
    (n : ℕ) (hn : n < 99) : ∃ i : Fin 4, PrimePower (a (n+i.val)) := by
  rw [unique ha]
  by_cases hzero : n = 0
  · subst n
    refine ⟨1, 2, 1, by decide, by decide, ?_⟩
    change seq 1 = 2^1
    exact (prefix_agrees 1 (by decide)).trans (by decide)
  by_cases hsmall : n ≤ 96
  · let m := (n+3)/4
    have hm : 1 ≤ m ∧ m ≤ 24 ∧ n ≤ 4*m ∧ 4*m < n+4 := by dsimp [m]; omega
    let i : Fin 4 := ⟨4*m-n, by omega⟩
    have hi : n+i.val = 4*m := by dsimp [i]; omega
    refine ⟨i, ?_⟩
    rw [hi, prefix_agrees (4*m) (by omega)]
    let k : Fin 24 := ⟨m-1, by omega⟩
    have hki : k.val+1 = m := by dsimp [k]; omega
    have hc := checked_isolates k
    change (entry (4*(k.val+1))).minFac.Prime ∧ _ at hc
    rw [hki] at hc
    obtain ⟨hp, he⟩ := hc
    exact ⟨(entry (4*m)).minFac, isolate_exp (entry (4*m)), hp,
      by unfold isolate_exp; split <;> decide, he⟩
  · let i : Fin 4 := ⟨98-n, by omega⟩
    have hi : n+i.val = 98 := by dsimp [i]; omega
    refine ⟨i, 3, 4, by decide, by decide, ?_⟩
    rw [hi, prefix_agrees 98 (by decide)]
    decide

#print axioms prefix_agrees
#print axioms admission_window
#print axioms not_every_window_has_prime_power
#print axioms earlier_window_has_prime_power

end FourCoprime
