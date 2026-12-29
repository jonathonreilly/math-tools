---
name: Averaging projections at moving cuts
does: Turn a local Poincaré bound into an angle bound between overlapping fixed spaces, with a squared gain in the overlap.
use_when: Neighboring constraints need not commute but non-neighbors do, and pinning at a single cut costs too much.
kind: decay-and-gaps
field: Metric geometry and algebraic complexity
status: proved
checked: Codex checked the moving-cut proof and derived a stronger Hilbert version below. The field-dependent contracting hypothesis was not verified.
source: https://github.com/anthropics/formal-math/blob/main/vp-vnp/paper.pdf pp. 39–41, Appendix F.2–F.3, Lemmas F.4–F.5 and Theorem F.6
found: 2026-12-22
---

## Statement

**PROVED** in the source for its windows of subgroups. Here is the metric argument with its needed hypotheses explicit. In a complete CAT(0) space let isometries $x_0,\ldots,x_{3u-2}$ commute for $|i-j|\ge2$, with a common fixed point, $u\ge2$ integral. Let $F[p,q)$ be the common fixed set of $x_p,\ldots,x_{q-2}$. Set $A=F[0,2u)$, $B=F[u,3u)$ and $M=A\cap B$. Assume
\[
 d(z,M)^2\le C\sum_j d(z,x_jz)^2
\]
for all $z$. For $a\in A$, $d(a,B)\ge(1-\zeta)d(a,M)$ if $4C\le\zeta^2(u-1)^2$, $\zeta\ge0$. If $\zeta\le1$ and $c>0$ satisfies $1-c^2\le(1-\zeta)^2$, the projections $a=P_A z,a'=P_B z$ obey
$d(a,a')^2\le r^2+r'^2+2crr'$ with $r=d(z,A),r'=d(z,B)$.

## Why it works

**CHECKED** first estimate. Project $a$ to $b_k=P_{F[k,3u)}a$, $u\le k<2u$. All generators fix $b_k$ except possibly $x_{k-1}$, by commutation and uniqueness of projection. That generator moves $b_k$ by at most $2d(b_k,b_{k-1})$ for $k>u$. The squared increments sum to at most $d(a,B)^2$ by projection onto nested sets. Average $b_{u+1},\dots,b_{2u-1}$ by the CAT(0) barycenter. The **CITED** barycenter contraction in mean distance (Lemma C.4) divides each displacement by $u-1$ before squaring. The average is within $d(a,B)$ of $a$ and within $\zeta d(a,M)$ of $M$. The second estimate uses CAT(0) convexity twice along the two diagonals (F.5).

**CHECKED** Hilbert refinement. Replace isometries by orthogonal projections $P_j$ commuting at distance at least two, use their ranges as fixed spaces, and assume $\|z-P_Mz\|^2\le C\sum_j\|(1-P_j)z\|^2$. Then
\[
 \|P_B P_A-P_M\|^2\le \frac{C}{C+u^2}.
\]
For $a\in A\ominus M$ use $b_k=P_{F[k,3u)}a$ for $u\le k\le 2u$. Even at $k=2u$ the earlier projections through $2u-2$ still fix $a$ and commute with the constraints defining $b_k$. Each $b_k$ belongs to $M^\perp$ and projects onto $b_u$ in $B$. Hence $z=\sum_{k=u+1}^{2u}b_k$ has norm at least $u\|b_u\|$. Only $b_k$ can contribute to $(I-P_{k-1})z$, and $P_{k-1}$ fixes $b_{k-1}$. Thus the energy is at most $\sum_{k=u+1}^{2u}\|b_k-b_{k-1}\|^2\le\|a\|^2-\|b_u\|^2$. Rearrange. Only these special sums need the assumed bound.

## Limits

One must supply $C$ at the right scale. A global spectral estimate for a sum of projections is still a statement about that sum. The source uses a conditional contraction on finite binary matrices to produce $C=o(u^2)$ and never assumes that for an arbitrary spin or gauge system. The direct Hilbert variant uses linear orthogonality.

## Tried on

- **Yang–Mills (2026-12-22) — ARGUED, worth testing.** Use conditional expectation off time slabs as the projections in the stationary path law. First check the restricted inequality on the sums above. A slow diffusive mode can force a cost of order $u^2$. See the transfer test for a version that avoids worst-case exterior pinning. No Wilson bound was obtained.
- **Spectral gap of quantum spin chains (2026-12-22) — ARGUED.** Use kernels of local positive terms in a frustration-free chain. A trivial common space or a divergent inverse finite-size gap can make this useless.
- Yang-Mills mass gap (2026-12-29), row 2756, gpt-6.3-astra max, four sessions, author only, not checked. Worked out on the Wilson field, one trial. Differentiated a conditional primitive at a ball boundary. Outcome: FAILED directly, §13.25. The covariance with the boundary score can involve the entire exterior. The component calculation (154) below replaces this primitive. Numbers in brackets are equations of the [write-up](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/astra63-toolkit-chains.md).
