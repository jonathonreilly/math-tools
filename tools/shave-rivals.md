---
name: Bounding competing walks by equal undershoots
does: A bounded offset mask selects exactly one nonnegative return path for each feasible word of set-valued increments.
use_when: Counting accepted words overcounts them by the number of feasible realizations.
kind: counting
field: Lattice walks and formal series
status: proved
checked: CHECKED by Codex by reconstructing both seams and the first-difference suffix argument
source: https://doi.org/10.5281/zenodo.25656416 §§2.2–2.4, Lemmas 2.2–2.3 and mask construction, pp. 4–9
found: 2026-12-26
---

## Statement

PROVED. A word is a sequence of nonempty subsets of the integers in [−L,L], L a nonnegative integer. A realization uses one allowed increment per letter, stays nonnegative and ends at zero. Given a realization a from h and any feasible starting height k with |h−k|≤2L, there is a realization b from k with
\[
|b_i-a_i|\le K=4L^2+2L+1
\]
at every time. Consequently a height and a mask of 2K+1 bits suffice to recognize the lexicographically greatest realization from zero.

## Why it works

CHECKED. Minimize Σ|x_i| for x=b−a and put D=2L. If a peak exceeds K, for each integer level D+1 through K take the last index before it and first after it with x strictly below that level. Both undershoots lie in 1,…,D. Two levels have the same pair. Write their nested cuts as l<u<peak<v<r and their difference as δ. Then x_u=x_l+δ and x_v=x_r+δ. Flatten [l,u] at x_l and [v,r] at x_r, and lower [u,v] by δ. At both joins the values agree. New increments are zero or unchanged, so the new path follows a or b step by step. Values stay between the original offset and zero, contradicting minimality. Apply the same construction to −x for a trough. D=0 is immediate.

Start the mask empty. For chosen increment s at a letter A and new height h′, take all offsets z+t−s with z in the old mask and t∈A, together with t−s for t>s in A. Keep only offsets in [−K,K] with h′ plus offset nonnegative. Accept at height zero if offset zero is absent. Any larger realization first differs by at most 2L. Apply the bound on its suffix so a rival survives to the end. Every recorded rival is genuine.

## Limits

One unbounded height remains. Above the boundary the mask is translation invariant. Bands of width K+L+1 reduce changes to one band, allowing first-descent factorization. The state cost includes 2^{2K+1}. Multiple coupled heights would invalidate the flattening argument. I did not replay the formal series elimination or Lean.

## Tried on

- Yang–Mills (2026-12-26), ARGUED. No direct use seen. Changing a sequence of intermediate SU(2) spins may preserve local fusion but change a recoupling weight. One signed recoupling already defeats unweighted canonical counting.
