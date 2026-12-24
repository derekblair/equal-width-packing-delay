module

public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Data.Fin.Tuple.Basic
public import Mathlib.Tactic

public section

namespace CoverCutoff

@[expose] /-- Number of vertices in j windows of length k stepped by step. -/
def nVerts (k step j : ℕ) : ℕ := sorry

@[expose] /-- Position i of window t in the union of j windows. -/
def window {k step j : ℕ} (t : Fin j) (i : Fin k) : Fin (nVerts k step j) := sorry

@[expose] /-- r packs pattern p: every window of r is order-isomorphic to p. -/
def Packs {k : ℕ} (p : Equiv.Perm (Fin k)) (step j : ℕ)
    (r : Equiv.Perm (Fin (nVerts k step j))) : Prop := sorry

@[expose] /-- Number of packings of p at the given step and occurrence count. -/
noncomputable def packCount {k : ℕ} (p : Equiv.Perm (Fin k)) (step j : ℕ) : ℕ := sorry

@[expose] /-- p is admissible at overlap shift d: its first and last k-d positions induce the same relative order. -/
def Admissible {k : ℕ} (p : Equiv.Perm (Fin k)) (d : ℕ) : Prop := sorry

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
