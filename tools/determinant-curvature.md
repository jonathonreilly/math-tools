---
name: Reading minimum spectral spacing from determinant curvature
does: Identifies the sharp mixed log derivative envelope of a real exponential determinant ratio.
use_when: A whole family of nodes can be varied and a spacing criterion is needed without locating individual zeros.
kind: rigidity
field: Total positivity
status: proved
checked: Codex checked the two-rate case, the sign of the kernel and limiting isolation
source: https://hexagonmath.org/2612.05868v1 §6, Proposition 6.1 and equation (14), pp. 11–13
found: 2026-12-22
---

## Statement

PROVED · For real \(\alpha_0<\dots<\alpha_n,\ n\ge1\), let \(\gamma\) be the minimum adjacent gap. Put \(V_\alpha(X)=\det(e^{-X_i\alpha_j})_{0\le i,j\le n}\). For \(d>0\) take \(P_d=V_\alpha/V_{(0,d,\ldots,nd)}\), extending by continuity at coincident nodes. For two distinct slots with values \(s,t\) and other nodes \(Y\),
\[
 \sup_{Y\in\mathbb R^{n-1}}\partial_s\partial_t\log P_d(Y,s,t)
 =B_d(t-s)-B_\gamma(t-s),\quad
 B_a(v)=v^{-2}-\frac{a^2}{4\sinh^2(av/2)},\quad B_a(0)=a^2/12 .
\]
All such derivatives are nonpositive iff \(d\le\gamma\).

## Why it works

PROVED · Use \(g,h\) spanning the two-dimensional nullspace of evaluations at \(Y\) with confluent derivatives at repetitions, \(h\) omitting the slowest rate. Set \(R=g/h\) after cancellation. The two-node factor is \(h(s)h(t)(R(t)-R(s))\). Its mixed logarithmic derivative is \(K_R=R'(s)R'(t)/(R(t)-R(s))^2\). To compare with \(q=e^{ax}\), \(0<a\le\gamma\), equality of kernels creates double contact at both nodes for
\((q-q(s))(g-R(t)h)-b(q-q(t))(g-R(s)h)\)
with \(b=q'(s)(R(t)-R(s))/((q(t)-q(s))R'(s))\). Including common zeros gives \(n+3\), exceeding \(n+2\) possible changes of sign. Identity forces spacing \(a\). For \(a<\gamma\) comparison at infinity therefore gives \(K_R<K_q\).

CHECKED · For a two-rate gap \(a\) the kernel is \(a^2/(4\sinh^2(av/2))\). The singular parts cancel in a ratio. Send \(j-1\) other nodes to positive infinity and \(n-j\) to negative infinity along distinct rays. Reverse ordering of rates and rays isolates exactly the two permutations differing at \(\alpha_{j-1},\alpha_j\). This reaches the stated envelope in the limit for a minimizing gap. The diagonal constant follows by expanding \(\sinh\).

## Limits

A test at finitely many node configurations gives no such converse. Rates must be distinct, and the comparison concerns all adjacent spacings. I did not check the strict attainment argument at coincident nodes in full.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · Failed for the full transfer spectrum as a direct criterion. Two excited rates \(1,1+\varepsilon\) above zero have fixed vacuum gap but arbitrarily small minimum spacing. A projected two-rate determinant would require prior isolation of the relevant excited level.
