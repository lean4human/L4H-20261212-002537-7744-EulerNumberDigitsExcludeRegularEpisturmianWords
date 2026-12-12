import Mathlib

def wishpool_target_prop : Prop :=
  ∀ (d b : ℕ) (hd : 2 < d), 2 ≤ b →
    ∀ (t : ℕ → Fin d) (letterCycle : Equiv.Perm (Fin d)) (a : ℕ → ℕ),
      (∀ k, 0 < a k) →
      let runStart : ℕ → ℕ :=
        Nat.rec (motive := fun _ => ℕ) 0 (fun k s => s + a k)
      let runLetter : ℕ → Fin d :=
        fun k => letterCycle ⟨k % d, Nat.mod_lt k (lt_trans (by decide : 0 < 2) hd)⟩
      let isPrefixOf : List (Fin d) → List (Fin d) → Prop :=
        fun u v => ∃ tailPart : List (Fin d), v = u ++ tailPart
      let isFactorOf : List (Fin d) → List (Fin d) → Prop :=
        fun w v => ∃ (beforeFactor afterFactor : List (Fin d)), v = beforeFactor ++ w ++ afterFactor
      ∀ (directive : ℕ → Fin d) (central : ℕ → List (Fin d)),
        (∀ k j : ℕ, j < a k → directive (runStart k + j) = runLetter k) →
        central 0 = [] →
        (∀ k : ℕ,
          let w := central k ++ [directive k]
          (central (k + 1)).reverse = central (k + 1) ∧
            isPrefixOf w (central (k + 1)) ∧
            (∀ v : List (Fin d), v.reverse = v → isPrefixOf w v →
              (central (k + 1)).length ≤ v.length)) →
        (∀ w : List (Fin d),
          (∃ i : ℕ, w = List.ofFn (fun j : Fin w.length => t (i + j.val))) ↔
            ∃ k : ℕ, isFactorOf w (central k)) →
        ∀ relabel : Fin d ↪ Fin b,
          (tsum (fun n : ℕ => ((relabel (t n)).val : ℝ) / (b : ℝ) ^ (n + 1))) ≠
            Real.exp 1 - (Int.floor (Real.exp 1) : ℝ)
