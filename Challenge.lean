module

public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Data.Fin.Tuple.Basic
public import Mathlib.Tactic

public section

namespace CoverCutoff

@[expose] def nVerts (k step j : ℕ) : ℕ := k+(j-1)*step

@[expose] def window {k step j : ℕ} (t : Fin j) (i : Fin k) : Fin (nVerts k step j) :=
  ⟨t.val*step+i.val,by
    have ht : t.val≤j-1 := by omega
    have hm := Nat.mul_le_mul_right step ht
    unfold nVerts
    omega⟩

@[expose] def Packs {k : ℕ} (p : Equiv.Perm (Fin k)) (step j : ℕ)
    (r : Equiv.Perm (Fin (nVerts k step j))) : Prop :=
  ∀ t : Fin j, ∀ a b : Fin k, (r (window t a)<r (window t b) ↔ p a<p b)

@[expose] noncomputable def packCount {k : ℕ} (p : Equiv.Perm (Fin k)) (step j : ℕ) : ℕ :=
  Nat.card {r : Equiv.Perm (Fin (nVerts k step j)) // Packs p step j r}

@[expose] def Admissible {k : ℕ} (p : Equiv.Perm (Fin k)) (d : ℕ) : Prop :=
  ∀ a b : Fin (k-d),
    p (Fin.castLE (Nat.sub_le _ _) a) < p (Fin.castLE (Nat.sub_le _ _) b) ↔
    p ⟨d+a.val,by have := a.isLt; omega⟩ < p ⟨d+b.val,by have := b.isLt; omega⟩

/-- Exact delay for equal-width permutation packings: for h ≥ 2 there are
admissible patterns of length 3h+1 and overlap 3h-2 whose packing counts
agree through h occurrences and differ by exactly the h-th Catalan number
at h+1 occurrences. -/
theorem equal_width_exact_delay {h : ℕ} (hh : 2≤h) :
    ∃ p q : Equiv.Perm (Fin (3*h+1)), Admissible p 3 ∧ Admissible q 3 ∧
      (∀ j, 1≤j → j≤h → packCount p 3 j = packCount q 3 j) ∧
      packCount q 3 (h+1) = packCount p 3 (h+1) + catalan h := by
  sorry

theorem equal_length_delay {h : ℕ} (hh : 2≤h) :
    ∃ p q : Equiv.Perm (Fin (3*h+1)), Admissible p 3 ∧ Admissible q 3 ∧
      (∀ j, 1≤j → j≤h → packCount p 3 j = packCount q 3 j) ∧
      packCount p 3 (h+1) < packCount q 3 (h+1) := by
  sorry

theorem width_cutoff_lower {h bound : ℕ} (hh : 2≤h)
    (H : ∀ p q : Equiv.Perm (Fin (3*h+1)), Admissible p 3 → Admissible q 3 →
       (∀ j, 1≤j → j≤bound → packCount p 3 j = packCount q 3 j) →
       ∀ j, 1≤j → packCount p 3 j = packCount q 3 j) :
    h+1≤bound := by
  sorry

end CoverCutoff
