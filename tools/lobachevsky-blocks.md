---
name: Coupled Lobachevsky blocks
does: Bounds a signed sum of eight one-body and sixteen pair terms sharply under one total-angle constraint.
use_when: A factorial exponent contains a rectangular array of differences sharing row and column slacks.
kind: bound
field: Quantum topology and hyperbolic geometry
status: proved
checked: Codex checked the slacks, multiplicities and equality case by hand. Lean verified the cleared curvature square in CutTests.lean.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/costantino-quantum-6j-hyperbolic.html §4, DE 1.6 and 1.9
found: 2026-12-28
---

## Statement

**PROVED** in the [background, DE 1.6](https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/costantino-quantum-6j-hyperbolic-background.html#Ba00c006c). Write $\Lambda(x)=-\int_0^x\log|2\sin t|\,dt$. For $a,b\in[0,\infty)^4$ with $\sum_i(a_i+b_i)=2\pi$,
$$
\sum_i(\Lambda(a_i)+\Lambda(b_i))-\tfrac12\sum_{i,j}\Lambda(a_i+b_j)
\le 8\Lambda(\pi/4).
$$
All eight angles equal to $\pi/4$ attain it.

**CHECKED** application. If $\sum_{i=1}^4 T_i=\sum_{j=1}^3 Q_j$, $T_i\le z\le Q_j$, $z\le r$ and $r>0$, use $h=2\pi/r$, $a_i=h(z-T_i)$, $b_j=h(Q_j-z)$ and the missing column $b_4=h(r-z)$. The total telescopes. The last column contributes $-\Lambda(hz)+\frac12\sum_i\Lambda(hT_i)$ by oddness and $\pi$-periodicity. This keeps the triangle normalizations inside the bound.

## Why it works

**PROVED** in [BlockBound, especially lines 90–250 and 313–415](https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/library/Canon/Lemmas/Hyperbolic/SixJGrowth/BlockBound.lean#L90-L415). Split each side into two pairs. In a $2\times2$ block take the four single terms minus all four mixed terms at full weight. Pair two disjoint blocks, then interchange the column pairs and average the two totals. Each single appears twice and each mixed term once.

When all four mixed arguments are at most $\pi$, a block of total $s$ is bounded by $4\Lambda(s/4)-4\Lambda(s/2)$. For $s<\pi$, center $(a_1,b_1)=(m+td,m-td)$ and $(a_2,b_2)=(n+te,n-te)$. The expression is even in $t$. With $X,Y,P,Q$ the four cotangents in that order, its second derivative is
$$
-d^2(X+Y)-e^2(P+Q)+(d-e)^2\left(\frac{XQ-1}{X+Q}+\frac{YP-1}{Y+P}\right).
$$
**CHECKED** the negative of this derivative is the sum of
$((Xd+Qe)^2+(d-e)^2)/(X+Q)$ and $((Yd+Pe)^2+(d-e)^2)/(Y+P)$. The denominators are positive by sine addition. This also works with a negative individual cotangent. Continuity handles endpoints. For $s\ge\pi$ use midpoint bounds on the two diagonal pairs and the reflected off-diagonal pair. The duplication identity $2\Lambda(x)-\Lambda(2x)=2\Lambda(\pi/2-x)$ gives the symmetric bound. For complementary totals the half-angle terms cancel and concavity on $[0,\pi/2]$ finishes.

## Limits

**CITED** for the remaining cases, the linked proof first subtracts a period from a variable at least $\pi$, or pairs an oversized mixed sum with its complementary pair using $\Lambda(x)+\Lambda(y)\le\Lambda(x+y)$ for $x,y\le\pi$, $x+y\ge\pi$. Do not assume global concavity. I did not replay those endpoint estimates or the discrete factorial errors. The paper's odd-level application loses $517\log r$ in the log magnitude after summation. It gives no lower bound against cancellation.

## Tried on

- Yang–Mills (2026-12-28) — **ARGUED, failed as a direct transfer.** Ordinary SU(2) recoupling has no root-of-unity angle budget. Even in the deformed model an extensive sum of the log errors swamps the torus difference unless canceled before taking absolute values.
- Volume conjecture (2026-12-28) — **ARGUED, open.** Use the bound on tetrahedral weights to test a proposed sharp upper rate. A required saddle outside the simultaneous equality constraints defeats saturation.
