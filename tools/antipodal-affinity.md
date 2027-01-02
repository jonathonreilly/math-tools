---
name: Excited mass from the affinity of opposite slices at doubled time
does: Bound the entire excited trace by a uniform real three-period test with a sharp two-level obstruction.
use_when: One can compare two opposite slices of the same spatial transfer at successively doubled periods without labeling its eigenstates.
kind: decay-and-gaps
field: Spectral theory and quantum information
status: conditional
checked: Assistant derived the test, sharpness and cell bound by hand. Lean 4.37.1 checked the rational crossing and descent.
source: https://arxiv.org/pdf/2612.36987 Supplement Lemma S3 pp. 11–12 (sorted fidelity and binning as inspiration), independent application here, related to LIBRARY tripled-slabs.md and dyadic-trace-ratio-openai-1225-a.md
found: 2026-12-29
---

## Statement

CHECKED, independent extension. Let \(T\ge0\) be bounded self-adjoint with simple top eigenvalue \(\lambda_0>0\), and \(T^u\) trace class for some \(u>0\). Put \(Z_s=\operatorname{Tr} T^s,\ A_s=Z_s/\lambda_0^s-1\), counting all multiplicities. Suppose at each \(s=2^j u,\ j\ge0\),
\[
 \boxed{\quad 24 Z_{3s/2}^2\ \ge\ 23 Z_s Z_{2s} .\quad}
\]
Then \(A_u<(81/256)^2<1/8\). A terminal value \(A_{2^nu}<(81/256)^2\) and the tests for \(0\le j<n\) suffice. The periods span a factor of two. The library's tripled comparison uses \(Z_{2s}^2/(Z_sZ_{3s})\), a different observable.

For nonnegative symmetric Hilbert–Schmidt kernels of the indicated half powers on a common reference space, put \(P_s(x,y)=K_{s/2}(x,y)^2/Z_s\), pointwise. These are the opposite-slice densities. Their affinity
\[
 H_s=\int\sqrt{P_s P_{2s}}=Z_{3s/2}/\sqrt{Z_s Z_{2s}}
\]
by composition. Thus the test also reads \(1-H_s^2\le1/24\). For a lattice use \(u\) even. The spectral statement alone needs no kernel.

## Why it works

CHECKED. Let \(r=\sqrt{A_s},\ d=\sqrt{A_{2s}}\). Then \(0\le d\le r^2\) by positivity. Splitting off the top in the sorted affinity and applying Cauchy–Schwarz on the remaining indices gives
\[
 H_s\le\frac{1+rd}{\sqrt{(1+r^2)(1+d^2)}},\quad
 \frac{1-H_s^2}{H_s^2}\ge\left(\frac{r-d}{1+rd}\right)^2 .
\]
Here the formula for \(H_s\) in terms of traces also defines it without kernels. If the conclusion fails, dominated convergence gives a last crossing \(r\ge81/256>d\). At such a crossing \((r-d)/(1+rd)>73/350>1/\sqrt{23}\). Indeed for \(r\ge9/16\) take \(d\le81/256\) and use monotonicity in both arguments. On \([81/256,9/16]\) use \(d\le r^2\) and strict positivity of the concave cubic \(350(r-r^2)-73(1+r^3)\) at both ends. This contradicts the test.

CHECKED. The sharp common cap for a strict test \(1-H_s^2<c_*\) forcing \(A_u<1/8\) can be given exactly. Write \(g(r)=(r-r^2)/(1+r^3)\). Choose the unique \(0<\alpha<1\) with \(g(\alpha)=g(\sqrt\alpha)\), and set \(c_*=g(\alpha)^2/(1+g(\alpha)^2)\). The derivative has sign \(1-2r-2r^3+r^4\), strictly decreasing through zero on \([0,1]\). Thus equality is possible only with the two arguments straddling the maximum, where the difference is strictly increasing. Substitution gives \((11/20)^2<\alpha<(4/7)^2\), hence \(\alpha^2<1/8<\alpha\). Repeat the crossing at \(r\ge\alpha>d\). Up to \(r=\sqrt\alpha\) the tangent is at least \(g(r)\ge g(\alpha)\), and above that point replace \(d\) by \(\alpha\). Equality of the worst loss is realized by \(T^u=\operatorname{diag}(1,\alpha)\). Its first two \(r\)'s are \(\sqrt\alpha,\alpha\), and all later ones give smaller losses. No larger cap works.

CHECKED. To certify the affinity by a partition, keep any finite or countable disjoint cells \(C\) on which \(l=\sqrt{P_{2s}/P_s}\) lies between positive bounds \(m_C,M_C\) with \(M_C/m_C\le e^{\delta_C}\). Use cells where both densities are positive. Then
\[
 H_s\ge\sum_C\frac{\sqrt{P_s(C)P_{2s}(C)}}{\cosh(\delta_C/2)} .
\]
Integrate \((M_C-l)(l-m_C)\ge0\) under \(P_s\) on the cell and apply AM–GM. The right side allows exceptional cells to be omitted. Without oscillation control coarse affinity gives the opposite inequality for a full partition.

## Limits

CHECKED. A repeated top, or a nearly repeated top tested only on a fixed finite time list, can pass with large excited mass. A mass gap for individual levels without multiplicity control is insufficient. [Lean](../work/2026-12-23/b15/Affinity.lean) checks the rational inequalities and descent over an ordered ring from the bounds on \(r,d\) and the squared affinity comparison. Kernel log. The spectral reduction, cell comparison and sharp constant are hand arguments. The source paper makes no Wilson claim.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED, first test to try. On each spatial triple in the four doublings take \(u=2\lfloor D/8\rfloor\) for \(D\ge8\). Then \(4u\le D\), giving \(A_D<1/4096\). A difference in probabilities of **one** opposite-slice event exceeding \(1/\sqrt{24}\) at any required scale rejects this route by \(\mathrm{TV}\le\sqrt{1-H_s^2}\). Test a long-wavelength gauge-invariant flux event first. Passing all coarse tests alone is inconclusive. Uniform Wilson control is open.
