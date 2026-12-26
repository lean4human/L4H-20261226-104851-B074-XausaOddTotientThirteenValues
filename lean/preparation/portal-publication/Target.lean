import Mathlib.Data.Nat.Totient

def xausaOdd (n : ℕ) : ℕ :=
  (List.range n).foldr (fun i t => Nat.totient (2 * i + 1 + t)) 0

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 1 ≤ n → xausaOdd n ∈ [1, 2, 6, 12, 18, 20, 22, 36, 42, 48, 72, 96, 108]
