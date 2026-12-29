---
name: Repairing early graphicality inequalities by block reflections
does: Count integrated walks passing late barriers by converting them into full survivors at a slightly larger size.
use_when: Small indices can be swapped in pairs and only the large-index constraints are known.
kind: counting
field: Random partitions
status: proved
checked: CHECKED by Codex by recomputing the late and early losses and the inverse multiplicity
source: https://doi.org/10.5281/zenodo.25649511 pp. 2–3 Lemma 11 and application in Lemma 12
found: 2026-12-26
---

## Statement

PROVED. For a partition of \(2n\) with Durfee side D let \(m_k\) count rows of length k below the square and \(g_k\) columns of height k to its right. Put \(\xi_k=m_k-g_k\), \(V_i=\sum_{k=1}^D\min(i,k)\xi_k\). Let A(n) count graphical partitions of \(2n\), equivalently those with \(V_i\ge i\) for \(1\le i\le D\) by the CITED Nash-Williams criterion. For integers \(L,s,q\ge1,W\ge0\) with \(3W\le2sq\), the number with \(D\ge L,\ V_i\ge i\) only required for \(L\le i\le D\), and \(\sum_{k\le L} k(m_k+g_k)\le W\) is at most
\(2^{s(1+\log_2 L)} A(n+q)\).

## Why it works

CHECKED. Subdivide each dyadic interval \([2^e,2^{e+1})\) into s equal pieces up to L. In each piece of negative total sign interchange every pair \((m_k,g_k)\). Denote the new differences by \(\xi'_k\). For any nonnegative 1-Lipschitz w, freezing w at one member of a block gives
\(\sum_B w(k)\xi'_k\ge-\sum_B k|\xi_k|/s\).
For a late i, w(k)=k on the changed range, and a swapped contribution changes by twice its new value. Loss is at most \(2W/s\). For \(i<L\) subtract \(iV'_L/L\) from \(V'_i\). The tail cancels and the remaining weight \(\min(i,k)-ik/L\) qualifies, so \(V'_i\ge i-3W/s\). Add \(2q\) ones below the square. Undo them and use one bit per block to invert.

## Limits

The price is exponential in the number of blocks. The added size costs a separate ratio of counts. In Lemma 12 the choice \(s\asymp\sqrt j\) lets a stronger large-deviation exponent pay both losses. The paper's asymptotic counting and Lean proof were not replayed.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct use. A sign reflection must preserve the unsigned weight or come with a small density cost and a correction that improves all earlier scales.
- Wang's monotonicity question for forced connectivity (2026-12-26) — ARGUED, untested. The count distortion would have to shrink to resolve consecutive sizes.
