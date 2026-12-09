import Mathlib

noncomputable def barrigaDftEdgeAllowance (n : ℕ) : ℕ := by
  classical
  exact 1 + ((Finset.range (n + 1)).filter (fun m => 6 ≤ m ∧ ¬ Nat.Prime m)).card

noncomputable def barrigaDftEntry (n : ℕ) (j k : Fin n) : ℂ :=
  (1 / (Real.sqrt (n : ℝ) : ℂ)) *
    Complex.exp ((-2 : ℂ) * (Real.pi : ℂ) * Complex.I *
      (j.val : ℂ) * (k.val : ℂ) / (n : ℂ))

def barrigaDftGraphRealizable {n : ℕ} (G : SimpleGraph (Fin n)) : Prop :=
  ∃ C : Matrix (Fin n) (Fin n) ℝ,
    let A : Matrix (Fin n) (Fin n) ℂ := fun j k => -Complex.I * (C j k : ℂ)
    let U := NormedSpace.exp A
    (∀ j k, C j k = C k j) ∧
    (∀ j k, j ≠ k → (C j k ≠ 0 ↔ G.Adj j k)) ∧
    ∃ (row col : Equiv.Perm (Fin n)) (outPhase inPhase : Fin n → ℝ),
      ∀ j k,
        Complex.exp (Complex.I * (outPhase j : ℂ)) *
          U (row j) (col k) * Complex.exp (Complex.I * (inPhase k : ℂ)) =
            barrigaDftEntry n j k

def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (G : SimpleGraph (Fin n)),
    6 ≤ n → ¬ Nat.Prime n → G.Connected →
    Nat.choose (n - 1) 2 - barrigaDftEdgeAllowance n ≤ Nat.card G.edgeSet →
    Nat.card G.edgeSet ≤ Nat.choose n 2 →
    barrigaDftGraphRealizable G
