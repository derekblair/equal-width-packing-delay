# Exact delay for equal-width permutation packings

Lean 4 formalization, prepared for the Palomar registry.

For each integer `h ≥ 2`, there are two admissible permutation patterns of
length `3h+1` with overlap `3h−2` whose prescribed consecutive-window packing
counts agree at every positive number of occurrences through `h`, while at
`h+1` occurrences the larger count exceeds the smaller by exactly the `h`-th
Catalan number (`CoverCutoff.equal_width_exact_delay`). In particular, any
equality-testing cutoff at this length and overlap is at least `h+1`
(`CoverCutoff.width_cutoff_lower`).

This strengthens the length-independent counterexample to Section 7, item 8
of Blitvić–Kammoun–Steingrímsson ([arXiv:2610.29846v1](https://arxiv.org/abs/2610.29846v1)).
It does not answer whether a cutoff depending on the pattern length exists.

Originally developed in [derekblair/math-proofs](https://github.com/derekblair/math-proofs)
PRs #51 and #52. `src/Challenge.lean` states the claim; `src/Solution.lean`
imports the proof. Build with `lake build`.
