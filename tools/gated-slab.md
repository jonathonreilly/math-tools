---
name: Purity from trimmed likelihood ranges
does: Bound a trace defect using a retained interval of likelihood ratios for each pair of conditional rows.
use_when: Exceptional boundary pairs ruin a uniform ratio and individual row normalizers are unknown.
kind: decay-and-gaps
field: Transfer operators and probability
status: conditional
checked: CHECKED by Codex by hand with a sharp two-value example. Lean checks the finite integer inequality and four-box arithmetic. The Wilson hypothesis is open.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-hypercube-Ramsey-number-has-linear-order-September-23-2026/paper.pdf §§3–4, gated comparison and tuple deletion, inspiration only. Slab extension below is separate.
found: 2026-12-26
---

## Statement

**CHECKED — conditional extension.** Let \(K(x,y)\ge0\) be a nonzero Hilbert–Schmidt kernel on probability spaces, \(Z=\int K^2\). Draw \(x,x'\) independently with density \(m(x)=\int K(x,y)^2\,dy/Z\). Write \(P_x(dy)=K(x,y)^2dy/(Zm(x))\) on nonzero rows. For each pair choose a measurable retained set \(G=G(x,x')\) on which
\[
 0<a\le K(x,y)/K(x',y)\le b<\infty
\]
with \(a,b\) allowed to depend measurably on the pair. The rows should be positive there. Allow the empty set. Put
\[
 c=\left(\frac{b-a}{b+a}\right)^2,\quad
 B=E[1-P_x(G)P_{x'}(G)(1-c)] .
\]
Then \(R=\operatorname{Tr}((KK^*)^2)/Z^2\ge1-B\). If \(B<1\), the log defect is at most \(B/(1-B)\). It suffices to budget \(E[P_x(G^c)+P_{x'}(G^c)+c]\). Selection depends on both rows, so measure **the same set** under both laws. In particular if the retained log ratio has oscillation \(w\), then \(c=\tanh^2(w/2)\le w^2/4\) for the corresponding endpoints.

## Why it works

Expanding the four-cycle gives \(R=E(\int\sqrt{dP_x\,dP_{x'}})^2\). Restrict the integral to \(G\). With \(d\mu=1_G K(x',y)^2dy,\ r=K(x,y)/K(x',y)\), set \(W=\int d\mu,\ S=\int r\,d\mu,\ H=\int r^2d\mu\). Integrating \((r-a)(b-r)\ge0\) gives
\[
 (a+b)^2 S^2\ge(H+abW)^2\ge 4abWH .
\]
Divide by the two full squared row norms and average. An arbitrary multiplicative row normalization cancels. The loss from oscillation is quadratic even with a different interval per row pair. This replaces the one-sided density cap in [gated tuple deletion](gated-tuple.md) by a two-sided estimate on a retained set.

## Limits

**CHECKED.** A reference probability with masses \(b/(a+b),a/(a+b)\) at ratios \(a,b\) attains both inequalities. Paying only the second row's exceptional probability fails. Take \(K(x',\cdot)=(1,\epsilon)\), \(K(x,\cdot)=(1,1/\epsilon)\) and retain the first site. The retained oscillation is zero and the second row's loss tends to zero while the full affinity tends to zero. Disjoint sectors with equal weights give purity \(1/2\) even with perfect agreement within sectors. [Lean source](../work/openai/b30/Gate.lean) and kernel output cover the integer secant, square bound and budget only. The integration and spectral steps are hand arguments.

## Tried on

- **ARGUED — four-dimensional Yang–Mills (2026-12-26), open.** At even \(D\) double axes successively at the same coupling. For rectangle \(j=0,1,2,3\) with \(j\) axes doubled, use the symmetric nonnegative half-time kernel \(K=T^{D/2}\) along the next undoubled axis, with half weights at the faces. Gluing gives \(R_j=Z_{j+1}/Z_j^2\). Thus \(16\log Z_0-\log Z_4=\sum_j2^{3-j}(-\log R_j)\). Uniform \(B_j\le1/1501\) suffices. If instead using a single fixed comparison law \(Q\) with density \(q\), apply the row bound to \(K(x,\cdot),\sqrt q\) and average over \(x\). The resulting \(1-B\) bounds \(\|K\sqrt q\|^2/Z\) from below, hence \(R\ge(1-B)^2\). Now \(B\le1/3001\) suffices since \(2(8+4+2+1)/3000=1/100\).
- **CHECKED falsifier.** Any pair of bounded boundary tests \(0\le f,g\le1\) with \(|\operatorname{Cov}(f(X),g(Y))|>\sqrt{B/8}\) under \(K^2/Z\) defeats the proposed pair budget. Indeed covariance equals half the mean of \((f(x)-f(x'))(P_xg-P_{x'}g)\). The first factor has second moment at most \(1/2\), the second at most \(1-R\) by Cauchy–Schwarz applied to the difference of the square roots times their sum. Test a winding indicator before estimating local plaquettes. A successful argument needs the two discarded masses and oscillation uniformly on the chosen refinement family. The inequality itself is group blind.
