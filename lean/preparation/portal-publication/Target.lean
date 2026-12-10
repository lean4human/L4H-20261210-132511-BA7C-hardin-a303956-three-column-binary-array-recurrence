import Mathlib

def HardinA303956.Admissible {n : ℕ} (A : Fin n × Fin 3 → Fin 2) : Prop :=
  (∀ i : Fin n, i.val = 0 → A (i, 0) = 0) ∧
  ∀ p : Fin n × Fin 3,
    (Finset.univ.filter (fun q : Fin n × Fin 3 =>
      q ≠ p ∧ q.1.val ≤ p.1.val + 1 ∧ p.1.val ≤ q.1.val + 1 ∧
      q.2.val ≤ p.2.val + 1 ∧ p.2.val ≤ q.2.val + 1 ∧ A q ≠ A p)).card ∈
        ({0, 1, 2, 5} : Finset ℕ)

noncomputable def HardinA303956.a (n : ℕ) : ℤ :=
  (Nat.card {A : Fin n × Fin 3 → Fin 2 // HardinA303956.Admissible A} : ℤ)

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 8 < n →
    HardinA303956.a n =
      HardinA303956.a (n - 1) + 2 * HardinA303956.a (n - 2) +
      3 * HardinA303956.a (n - 3) + 2 * HardinA303956.a (n - 4) -
      2 * HardinA303956.a (n - 5) - 6 * HardinA303956.a (n - 6) -
      4 * HardinA303956.a (n - 7)
