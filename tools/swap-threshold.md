---
name: One testing threshold for a replica swap
does: Bound the fourth trace ratio of a positive kernel from one directed testing advantage for the two pairings of its endpoints.
use_when: A fixed multiplicative slack is affordable on most records but likelihood moments or uniform likelihood ratios are too expensive.
kind: decay-and-gaps
field: Statistical decision theory and transfer operators
status: conditional
checked: CHECKED by Codex in Lean 4.33.1 for the ordered-ring inequalities, thresholds and budgets, by hand for the integration and trace conversion
source: https://hexagonmath.org/2612.09477v1 §2 pp. 3–4 for threshold advantages. Derived here in coverage.md, work/SwapTest.lean and work/Pool.lean, using LIBRARY stopped-pairing.md and swap-affinity.md
found: 2026-12-29
---

## Statement

CHECKED extension motivated by the paper. Let P,Q be probabilities interchanged by a measurable involution. With densities p,q relative to a common dominating measure set
\[
 A=\int\sqrt{pq},\quad H_k=\int(p-kq)_+=\sup_E[P(E)-kQ(E)].
\]
For \(r>1,\ k=r^2\),
\[
 (1-1/k)H_k\ \le\ 1-A\ \le\
 \frac{(r-1)^2}{1+r^2}+\frac{2r}{1+r^2}H_k.
\]
The upper bound is sharp for general interchanged laws at every \(H_k\in[0,1]\).

For a real symmetric nonnegative pointwise kernel K on a probability space with \(0<Z=\int K^2<\infty\), take \(P\) of density \(K(x,y)^2K(x',y')^2/Z^2\) on four independent reference coordinates and Q obtained by swapping \(y,y'\). Then \(A=\operatorname{Tr}K^4/Z^2\). In particular
\[
 H_{(81/79)^2}\le1/3000\quad\Longrightarrow\quad
 -\log A\le1/1500 .
\]

CHECKED pooled form. Take four such experiments indexed by \(j=0,1,2,3\) with weights \(w_j=2^{3-j}\). First choose and disclose j with probability \(w_j/15\), using the same probabilities for P and Q. Write \(H_k^{\rm mix}\) for the testing advantage on this disjoint union. For any \(R_j\ge A_j\),
\[
 H_{(81/79)^2}^{\rm mix}\le1/2880
 \quad\Longrightarrow\quad \sum_j w_j(-\log R_j)\le1/100.
\]
No individual cap is required. For a symmetric pointwise nonnegative transfer T with finite powers and traces as below, let \(m,n\ge1\), \(m+n=D\), \(K(x,y)=\sqrt{T^m(x,y)T^n(x,y)}\) using pointwise multiplication. Then \(Z=\operatorname{Tr}T^D\) and \(R=\operatorname{Tr}T^{2D}/Z^2\ge A\), with equality for \(m=n\).

## Why it works

Write \(u=\sqrt{\max(p,q)},v=\sqrt{\min(p,q)}, h=(u^2-r^2v^2)_+\). The three integrals of \(u^2+v^2,h,(u-v)^2\) are respectively \(2,2H_k,2(1-A)\). The middle equality uses the involution. The difference
\[
 (r-1)^2(u^2+v^2)+2rh-(1+r^2)(u-v)^2
\]
is \(2(rv-u)(ru-v)\) for \(u\le rv\) and \(2(1+r^2)v(u-rv)\) otherwise. On the active set the lower bound follows from \(r^2(u-v)^2-(r^2-1)h=(u-r^2v)^2\). Integrate. For sharpness mix a swapped two-atom pair \((k,1)/(1+k)\) and its reverse with a disjoint perfectly distinguishable swapped pair, using common mixture weight \(H_k\) for the latter. Both pointwise inequalities used for the upper bound are then equalities.

The four factors under the square root form a cycle, giving the trace by symmetry. For \(r=81/79\), \(6401(1-A)\le2+6399H_k\). The stated hypothesis gives \(1500(1-A)\le A\), so \(-\log A\le(1-A)/A\). Equivalently one needs \(P(E)\le (81/79)^2 Q(E)+1/3000\) for every event, or just the maximizing event \(p>kq\).

For the mixture \(15H_k^{\rm mix}=\sum w_jH_{k,j}\le1/192\), since the optimizing event can be chosen separately on each component. Thus \(L=\sum w_j(1-A_j)\) satisfies \(6401L\le30+6399/192\), so \(101L\le1\). Each \(A_j\ge100/101\). Consequently \(-\log R_j\le(101/100)(1-A_j)\). For unequal times put \(T^m,T^n\) alternately around the four-cycle and then exchange the colors. Each product integrates to \(\operatorname{Tr}T^{2D}\). Cauchy–Schwarz on their geometric mean proves the claimed inequality.

## Limits

The paper proves a different recovery result. Its convention for H is used here. The upper envelope concerns all involution pairs, with no claim of sharpness for four-cycle densities. A few coarse tests only lower-bound H. The pointwise kernel sign is essential. [Lean](../work/2026-12-27/b08/SwapTest.lean) checks the scalar inequalities after clearing denominators, the finite sum over swapped orbits, the threshold implication, the sign veto below and the final four weights. Axiom report. [Pool.lean](../work/2026-12-27/b08/Pool.lean) checks the pooled arithmetic and first-axis veto with these dependencies. Integration, the operator trace formula, logarithms and the Wilson application are hand arguments.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED. Open. On each successive rectangular doubling with the same coupling and the current short axis as time, take \(m=\lfloor D/2\rfloor\), \(n=D-m\). The four log deficits have weights 8,4,2,1. Try a change of variables lifting the endpoint exchange on two independent paths, with density distortion at most k and average exceptional probability at most \(1/2880\) under the disclosed rectangle law. The estimate must cover neutral excitations. An unsummed cost per fine boundary link, or the same successful lift in the weak abelian theory, defeats the proposed mechanism.
- Balanced-sign veto (2026-12-29) — CHECKED. In the single-pair law \(K^2/Z\), take fair signs on each endpoint with absolute correlation c, reversing one sign if needed. The sign table has cells \((1+cst)/4\) at signs s,t. For two pairs let E require opposite first signs and both pairs matched. Then \(P(E)=(1+c)^2/8,\ Q(E)=(1-c)^2/8\). At \(1/75\le c\le1\) this gives \(P(E)-kQ(E)>1/3000\) for the specified k. This rejects the sufficient test only. No Wilson data used.
- Pooled veto (2026-12-29) — CHECKED. Use that event only on the first rectangle and the empty event elsewhere. If \(c_0\ge1/72\), then \(8[P_0(E)-kQ_0(E)]>1/192\), so even the pooled hypothesis fails.
- Mixing of reversible Markov chains (2026-12-29) — open. Try bounding the optimal advantage of predicting which endpoints were paired, allowing a fixed prior bias.
