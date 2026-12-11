import Mathlib

private abbrev GudaySahinLagVector (r m : ℕ) := Fin r → Fin (m + 1)

private def gudaySahinRowIndex {r : ℕ} (hr : 0 < r) (n : ℕ) : Fin r :=
  ⟨n % r, Nat.mod_lt n hr⟩

/-- Row indices start at zero, so `lags 0` is the paper's first component. -/
private def gudaySahinAdmissible (r m : ℕ) (hr : 0 < r) (degree : ℕ) :
    Finset (GudaySahinLagVector r m) :=
  Finset.univ.filter fun lags =>
    (∑ i, (lags i).val) = degree ∧
      ∀ i : Fin r, i.val ≠ 0 → (lags i).val % r ≠ ((lags ⟨0, hr⟩).val + i.val) % r

private def gudaySahinLagProduct {R : Type*} [CommMonoid R] {r m : ℕ}
    (a : Fin r → Fin (m + 1) → R) (lags : GudaySahinLagVector r m) : R :=
  ∏ i, a i (lags i)

private def gudaySahinSign {R : Type*} [Ring R] (negative : Bool) : R :=
  if negative then -1 else 1

/-- Each vector has a unique total lag, so one Boolean per vector allows independent
choices of either sign in every coefficient, including degree zero. -/
private def gudaySahinCoefficient {R : Type*} [CommRing R] {r m : ℕ} (hr : 0 < r)
    (a : Fin r → Fin (m + 1) → R) (negative : GudaySahinLagVector r m → Bool) (degree : ℕ) : R :=
  ∑ lags ∈ gudaySahinAdmissible r m hr degree, gudaySahinSign (negative lags) * gudaySahinLagProduct a lags

private def gudaySahinSourceRecurrence {R : Type*} [Semiring R] {r m : ℕ} (hr : 0 < r)
    (a : Fin r → Fin (m + 1) → R) (q : ℕ → R) : Prop :=
  ∀ n : ℕ, m ≤ n → q n = ∑ j : Fin m, a (gudaySahinRowIndex hr n) j.succ * q (n - j.succ.val)

private def gudaySahinSignedRecurrenceAt {R : Type*} [CommRing R] {r m : ℕ} (hr : 0 < r)
    (a : Fin r → Fin (m + 1) → R) (q : ℕ → R)
    (negative : GudaySahinLagVector r m → Bool) (n : ℕ) : Prop :=
  q n = ∑ j : Fin m, gudaySahinCoefficient hr a negative (j.succ.val * r) * q (n - j.succ.val * r)

/-- Conjecture 1 over the reals, with the signed recurrence required for every index at least `m * r`. -/
def wishpool_target_prop : Prop :=
  ∀ (r m : ℕ) (hr : 0 < r), r < m →
    ∀ (a : Fin r → Fin (m + 1) → ℝ) (q : ℕ → ℝ),
      (∀ i, a i 0 = 1) → gudaySahinSourceRecurrence hr a q →
      ∃ negative : GudaySahinLagVector r m → Bool,
        ∀ n : ℕ, m * r ≤ n → gudaySahinSignedRecurrenceAt hr a q negative n
