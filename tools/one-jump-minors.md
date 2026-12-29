---
name: Preserving successive minors by a single rank jump
does: Make an obstruction survive arbitrary interleavings of elementary lifts and projections by placing copies in successive contractions.
use_when: Each perturbation has a monotone binary effect on rank along nested sets.
kind: rigidity
field: Matroid theory
status: proved
checked: CHECKED (Codex) by contracting prefixes and comparing all ranks in a Boolean interval, with a sharpness example. Lean verified that a monotone binary sequence changes at most once.
source: https://github.com/Alphoenixx/preprints/blob/cd08b3e1592051bd19cf9b5c48a28e4982e893f7/preprints/Counterexamples-to-Structure-Conjectures-for-Matroids-Excluding-a-Uniform-Minor-December-26-2026/paper.pdf pp. 6–7, Lemmas 3.1–3.2
found: 2026-12-28
---

## Statement

PROVED. Let $D$ be a finite matroid and $t\ge0$ an integer. If $P$ contains a direct sum of $t+1$ copies of $D$ as a minor, every matroid obtained on the same ground set by at most $t$ elementary lifts or projections has a $D$ minor. A projection replaces $K\setminus e$ by $K/e$ and a lift reverses this. No representability is required.

## Why it works

CHECKED. Write the minor as $(P/C)|\bigcup E_i$ on disjoint blocks. Fix $A_i=C\cup E_1\cup\cdots\cup E_i$. Track $(Q/A_{i-1})|E_i$ throughout the edits. One projection drops the rank of $X$ by
$$\delta(X)=r_K(\{e\})-[r_K(X+e)-r_K(X)].$$
This is zero or one, nondecreasing by submodularity. Where $\delta(A_i)=\delta(A_{i-1})$, it is constant throughout the interval. For every $Y\subseteq E_i$ it therefore cancels out of $r_Q(A_{i-1}\cup Y)-r_Q(A_{i-1})$. At most one block changes. Reverse the comparison for lifts. The union of affected indices has size at most $t$. This reasoning only needs the initial successive minors to be copies, even without a direct sum.

## Limits

CHECKED. The count is sharp for a one-element nonloop. Starting from a free matroid on $t$ elements one can project along a new parallel copy of each in turn, ending with only loops. A perturbation with small rank difference but no monotonicity need not obey this accounting.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED use only as a falsifier of arguments based on rank-one boundary edits. A rank-one covariance edit can change every diagonal block. Without the monotone integer defect the analogy fails.
- Excluded-minor structure (2026-12-28) — PROVED use on the dual construction of §8. It suffices that a forbidden obstruction is minor-closed on the target side.
