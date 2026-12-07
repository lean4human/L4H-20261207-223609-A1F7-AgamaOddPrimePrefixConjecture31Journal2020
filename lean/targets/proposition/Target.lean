import Mathlib

def wishpool_target_prop : Prop := (
∀ (ps : List ℕ) (last : ℕ), (ps.head? = some 3 ∧ ps.getLast? = some last ∧
    ps.Pairwise (· < ·) ∧ ∀ p : ℕ, p ∈ ps ↔ p.Prime ∧ Odd p ∧ p ≤ last) → Odd ps.length →
    ((ps.toFinset.sum (fun p => (p : ℤ))) ∣ (ps.toFinset.prod (fun p => (p : ℤ)))) ∨
      (ps.toFinset.sum (fun p => p)).Prime ∨
      ((ps.toFinset.sum (fun p => p)).primeFactors.filter
        (fun q => ¬ q ^ 2 ∣ ps.toFinset.sum (fun p => p))).card = 2
)
