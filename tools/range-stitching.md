---
name: Stitching independent ranges into one longer walk
does: Replace many short walk ranges by a single long range in a decreasing test with an explicit failure probability.
use_when: The desired event depends on a union of visited sites and a union bound over individual sites is too expensive.
kind: comparison
field: Markov chains
status: proved
checked: CHECKED by Codex by an independent first-success coupling.
source: https://doi.org/10.5281/zenodo.25645138 §3, Lemmas 3.1–3.4 and Proposition 3.3, pp. 7–9.
found: 2026-12-28
---

## Statement

**PROVED.** For a finite time-homogeneous Markov chain, assume \(\sup_{x,y}P_x(\tau_y>T)\le q\le1\), counting time zero. Let \(T,s\ge0\) be integers, \(r,m\ge1\) integers, and \(U\) the union of ranges through time \(T+s\) of \(rm\) independent copies starting at arbitrary fixed sites. For any \(w\) and inclusion-decreasing \(F:2^V\to[0,1]\),
\[
 E F(U)\le E_w F(R[0,rs])+r q^m.
\]
Here \(R\) is one copy. If \(Q=\sup_w P_w(\tau_{\rm cov}>rs)\) and \(Q+rq^m<1\), the expected joint cover time is at most \((T+s)/(1-Q-rq^m)\) for \(T+s\ge1\).

## Why it works

**CHECKED.** Split into fresh groups of \(m\). Target \(w\) in the first group, then the current endpoint. Examine walks in order only up to first hit or timeout. Use the first success and its next \(s\) steps. Conditional on the past the probability of no success is at most \(q^m\), and selection has not inspected the successful future. On failure generate a fresh \(s\)-step segment from the target for the comparison walk. This gives the correct unconditional long walk without conditioning its law on all groups succeeding. Except on a union of probability at most \(rq^m\), its range is contained in \(U\). For cover times restart all groups in blocks of \(T+s\), ignoring sites previously visited. The uniform estimate gives a geometric tail.

## Limits

No reversibility is needed here. Choosing a successful walk based on its subsequent range biases the next segment. Tests sensitive to order, occupation counts or correlations between groups do not follow from set inclusion.

## Tried on

- Yang–Mills (2026-12-28), ARGUED. No use seen. A trace with forced closure is not a decreasing test of visited sites, and the terminal segment of a bridge lacks the fresh law.
- Parallel cover times (2026-12-28), PROVED in the source. Combining with early-hit control yields logarithmic speedup. For other chains first test the uniform miss probability.
