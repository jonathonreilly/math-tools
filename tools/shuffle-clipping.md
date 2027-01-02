---
name: A short-list reference law for shuffled outputs
does: Bound a permutation likelihood by the sum of individual information excesses over log population size.
use_when: Rows can repeat and a second moment for random matching is too expensive.
kind: bound
field: Information theory
status: proved
checked: Assistant checked the two clipping cases and the reference cost
source: https://arxiv.org/pdf/2612.36958 §4.3 Lemma 2 pp. 10–11
found: 2026-12-29
---

## Statement

PROVED. Use base-two logs. Fix a memoryless channel \(V\) from \(q\) letters to a countable alphabet. Let \(n,L\ge1\) and take \(n\) deterministic length-\(L\) words \(x_i\) of a common empirical law \(P\). Draw independent \(Y_i\sim V_i=V^{\otimes L}(\cdot\mid x_i)\). Let \(S_x\) be their law after uniform shuffling and \(Q=(PV)^{\otimes L}\). Put \(k=\lfloor n/(L+1)\rfloor,\ h=k+1\). For every ordered list \(v\) of \(k\) length-\(L\) words set
\[
 \nu_v=(hQ+\textstyle\sum_{\ell}V^{\otimes L}(\cdot\mid v_\ell))/(2k+1),\quad
 R=q^{-kL}\sum_v\nu_v^{\otimes n}.
\]
For \(t>0\), outside probability \(2^{-t}\),
\[
 \log(S_x/R)(Y)\le\sum_i[\log(V_i/Q)(Y_i)-\log n]_+
 +n(\log e+\log q+1+\log(L+1))+t .
\]
Evaluate individual scores before shuffling. Independent batches share one \(t\) by multiplying the estimates.

## Why it works

CHECKED. Relax permutations to all maps to bound \(S_x\le e^n\mu^{\otimes n}\) for the row average \(\mu\). A single list costs \(kL\log q\le n\log q\). Sample \(k+1\) row indices independently with replacement. At a fixed output write \(a_j=V_{I_j}/Q,\ s=\sum_{j=1}^k a_j\). For \(a_0\le h\) enlarge the denominator \(a_0+s\) to \(h+s\) on the left of
\[
 \frac{h\min(a_0,h)}{h+s}\le\frac{ha_0}{a_0+s}.
\]
For \(a_0>h\) cross multiplication reduces to \(hs\le a_0s\). The right side has mean at most 1 by symmetry (zero over zero counts as zero). Summing with weight \(\mu\) gives some fixed list with row-average expectation of \((\mu/\nu_v)\min(1,hQ/V_i)\) at most 2. Independence and AM–GM give a product expectation at most \(2^n\). Apply Markov and \(n/h\le L+1\).

## Limits

ARGUED. The cost \(O(n\log L)\) can swamp a small deficit. I did not verify the full coding theorem. Unlike a shuffled second-moment calculation this gives a tail bound for a fixed array.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED, failed as a direct estimate. With \(n\) growing like a boundary area even the list overhead diverges, and neighboring patches need not be independent.
