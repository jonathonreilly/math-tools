---
name: Separating short paths by a common multilinear evaluation
does: Make low-alphabet partitions whose unions can still separate every pair beyond a prescribed graph radius after few deletions.
use_when: A counterexample needs many separated rows but a small uniform cover of the absolutely convex column hull.
kind: counterexample
field: Finite geometry and metric entropy
status: proved
checked: Codex checked the repeated-index polynomial, disjoint-support probability, path test and polar constants by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Counterexamples-to-the-duality-conjecture-for-metric-entropy-September-24-2026/main.pdf §§2, 4–5
found: 2026-12-22
---

## Statement

**PROVED.** Fix \(0<\theta<1\) and positive integers \(r,h\). Set
\(D_j=\binom{r+j-1}{j},\ w=2D_h,\ u=\lceil hw/\theta\rceil\).
For any prime \(p>\max(h,h^2u^{2h})\), take \(E=\mathbb F_p^r\) and \(X\) the symmetric \(h\)-linear forms on \(E\). There exist \(t_1,\ldots,t_u\in E\) such that for every nonzero \(Z\in X\) some \(T\subset[u]\) missing at most \(\theta u\) indices has
\[
 Z(t_{i_1},\dots,t_{i_h})\ne0\quad\text{for all }(i_1,\dots,i_h)\in T^h
\]
including repetitions. Label \(x\) by \(L_i(x)=x(t_i,\cdot,\ldots,\cdot)\). There are \(p^{D_h}\) points and at most \(p^{D_{h-1}}\) labels per partition. For each distinct \(x,y\), retaining a suitable such \(T\) leaves graph distance \(>h\) when equality in any retained label makes an edge.

## Why it works

**CHECKED** by hand. Sample independent uniform directions. Every tuple evaluation is a nonzero polynomial of degree \(h\) as setting its distinct variables equal gives the diagonal polynomial of \(Z\). The multinomials are units since \(p>h\). A zero costs at most \(h/p\) by the polynomial zero bound. Only insist on independence for disjoint index supports. The probability of some \(Z\) admitting \(w\) disjoint zero tuples is at most
\(p^{D_h}u^{hw}(h/p)^w=(h^2u^{2h}/p)^{D_h}<1\).
Delete the support of a maximal disjoint family for that \(Z\). It hits all zero tuples. For a path of length \(\le h\), put one witnessing label direction per edge into a single tuple, padding by repetition. Every edge difference vanishes there by symmetry, so their sum \(y-x\) does too, a contradiction.

**PROVED** application. Use all admissible \(T\) and the logarithmic columns of [partition pivots](partition-pivots.md) with \(\log3/\log(h+1)\le\theta\). At column \((x,T)\), rows \(R_x,R_y\) differ by one. For \(Y=X\times\mathcal T,\ L=B_\infty^Y,\ K=3\operatorname{absconv}\{R_x\}+\theta L\), one has
\[
 N(K,L)\ge p^{D_h},\qquad N(L^\circ,38\theta K^\circ)\le Q^2
\]
with \(Q\) from that entry at \(q=p^{D_{h-1}}\). Indeed \(3R_x\) are separated by more than the cube diameter. In each signed-net cell choose a true coefficient vector from the unit \(\ell_1\) ball. For differences \(\delta\) within the cell the support function is \(3\|\sum\delta_y g_y\|_\infty+\theta\|\delta\|_1\le36\theta+2\theta\). This also explains the thickening needed for interior.

## Limits

Choose \(\theta=1/(1000a)\) for fixed scale \(a\ge1\), then \(h\), then large \(r\), then an arbitrarily large prime. Since \(D_{h-1}/D_h=h/(r+h-1)\), the polar to primal log-cover ratio at \(a^{-1}\) can be made arbitrarily small. The parameter order absorbs the fixed encoding cost, at an enormous dimension. There is no common \(T\) for all differences in the argument. I did not check optimality of the prime threshold.

## Tried on

- **ARGUED — Yang–Mills (2026-12-22), no direct use.** The pair-dependent deletion is incompatible with a single fixed transfer operator. Use as a warning if estimating all boundary states from a small dual net. The counterexample does not have the positivity and geometry of a Wilson kernel.
- **ARGUED — quantitative duality of covering numbers (2026-12-22), open.** The construction probes necessary dimension losses. Test an improved dimension bound first against the required prime size.
