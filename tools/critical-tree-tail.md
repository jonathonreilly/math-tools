---
name: Logarithmic gain from repeated tree response
does: Bounds the number of large coordinates by averaging tests propagated to successive generations.
use_when: Individual edges contract but the sum of squared child coefficients can equal one.
kind: concentration
field: Probability and statistical mechanics
status: proved
checked: Codex — derived the finite constant by counting ancestors, checked the forcing threshold
source: https://hexagonmath.org/2612.08326v1 §5.1, large-response level sets
found: 2026-12-26
---

## Statement

PROVED mechanism, quantitative form. On a finite rooted forest let \(A_{vi}\ge0\) vanish except for children \(i\) of \(v\), with \(\sum_i A_{vi}^2\le1,\ A_{vi}\le q<1\). Let \(h=-Ah-g\) be real and let \(K\ge0\) be integral. If \(x>0\) and
\[
 \max_v\sum_{j=0}^{K-1}(A^j|g|)_v\le x/2,
\]
then for \(U=\{v:|h_v|\ge x\}\),
\[
 |U|\le\frac{4(1+q)}{(1-q)(K+1)}\,\frac{\|h\|_2^2}{x^2}.
\]
An empty sum is zero. Thus \(K\) of order \(\log W\) removes that factor from a square-tail bound.

## Why it works

CHECKED. Iteration implies \(A^j|h|\ge x/2\) on \(U\) for each \(0\le j\le K\). Let \(v_j=(A^*)^j1_U\). For \(j\le l\), \(A^j(A^*)^j\) is diagonal with entries at most one by disjoint descendant sets and the row bound. Each vertex has at most one ancestor at distance \(l-j\), so \(\langle v_j,v_l\rangle\le q^{l-j}|U|\). Sum the geometric series in the squared norm of \(\sum v_j\), then apply Cauchy–Schwarz against \(|h|\).

PROVED application. For conditional hard-core occupations \(p_v\) given empty parent, the response \(D_v\) of log odds to common log activity satisfies \(D_v=1-\sum_i p_iD_i\). Take \(h_v=p_v^a(D_v-1)\), \(A_{vi}=p_v^a p_i^{1-a}\), \(g_v=p_v^a\sum_i p_i\). The paper optimizes the row inequality over integer branching numbers in §5.6.

## Limits

The gain concerns large coordinates only. I did not certify the numerical brackets in the degree-five optimization or the full limit classification. Overlap can destroy the diagonal estimate even with good row norms.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, worth a test on nested block responses. Propagate an invariant boundary perturbation for \(K\) scales. Bound the Gram matrix across generations **including** all paths reaching the same block. CHECKED obstruction. A two-by-two matrix with every entry \(1/\sqrt2\) has unit squared row sums but norm \(\sqrt2\). Reject a proof using row bounds alone. A further Wilson-specific forcing estimate is missing.
