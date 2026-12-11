import Mathlib

def wishpool_target_prop : Prop :=
  let eligible (v : ℕ) (G : SimpleGraph (Fin v)) : Prop :=
    G.Connected ∧
      (∀ a : Fin v, (G.induce ({a}ᶜ : Set (Fin v))).Connected) ∧
      (∃ d : ℕ, ∀ a : Fin v, Nat.card { b : Fin v // G.Adj a b } = d)
  let matchingCount (v : ℕ) (G : SimpleGraph (Fin v)) (i : ℕ) : ℕ :=
    Nat.card { M : SimpleGraph (Fin v) //
      (∀ a b : Fin v, M.Adj a b → G.Adj a b) ∧
      (∀ a b c : Fin v, M.Adj a b → M.Adj a c → b = c) ∧
      Nat.card { e : Sym2 (Fin v) // e ∈ M.edgeSet } = i }
  let violates (v : ℕ) (G : SimpleGraph (Fin v)) : Prop :=
    ∃ k i : ℕ, 2 ≤ k ∧ 0 < matchingCount v G (i + k) ∧
      0 < (fwdDiff 1)^[k]
        (fun j : ℕ =>
          Real.log ((j.factorial * (v / 2 - j).factorial * matchingCount v G j : ℕ) : ℝ))
        i
  let orbit (v : ℕ) (G : SimpleGraph (Fin v)) : Set (SimpleGraph (Fin v)) :=
    { H | ∃ e : Fin v ≃ Fin v, ∀ a b : Fin v, G.Adj a b ↔ H.Adj (e a) (e b) }
  let total (v : ℕ) : ℕ :=
    Nat.card { C : Set (SimpleGraph (Fin v)) //
      ∃ G : SimpleGraph (Fin v), eligible v G ∧ orbit v G = C }
  let bad (v : ℕ) : ℕ :=
    Nat.card { C : Set (SimpleGraph (Fin v)) //
      ∃ G : SimpleGraph (Fin v), eligible v G ∧ violates v G ∧ orbit v G = C }
  ∀ ε : ℝ, 0 < ε → ∃ V : ℕ, 3 ≤ V ∧
    ∀ v : ℕ, V ≤ v → (bad v : ℝ) / (total v : ℝ) < ε
