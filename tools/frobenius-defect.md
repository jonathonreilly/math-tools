---
name: Using two fixed twists before Frobenius amplification
does: Controls the third Chern character by a defect that can vanish at arbitrarily large rank.
use_when: A residual complex has small lower characters but naive bounds on all its sections or on all restricted sections charge its full rank.
kind: bound
field: Algebraic geometry in mixed characteristic
status: proved
checked: Codex checked the duality obstruction, restriction cancellation, variance factor three and leading cubic coefficient.
source: https://github.com/openai/math/blob/25d68c071b/preprints/Prescribed-large-volume-charges-on-threefolds-with-trivial-canonical-bundle-September-24-2026/paper.pdf §§4–6, especially §6 on Frobenius presentation, restriction image and final limit
found: 2026-12-26
---

## Statement

**PROVED.** Use the normalized $(r,d,w,z)$ and tilt slope of [wall-defect](wall-defect.md). For smooth projective complex threefold $X$, very ample $H$, rational $B_0$ with $H^2 B_0=0$, there exist $A>0,C\ge0$ uniform for either sign of $B_0$ and every real $b$ such that every finite-slope tilt-semistable $E$ at $(A,b)$ with $w=A^2r/2$ satisfies
\[
 z-A^2 d/6\le C e,\qquad e=d-A|r|.
\]
No restriction on $K_X$ is imposed. The discriminant gives $d\ge A|r|$, hence $e\le\Delta/d\le2e$.

**PROVED reusable step.** Reduce $|b|$ to at most 1 by integral twists. Write $D=qB_0$ for a fixed integral representative, $q>0$. Spread the fixed polarized geometry over a finitely generated integral subring of $\mathbb C$ and localize. On its smooth geometric fibres of characteristic $p>0$ let $F$ be Frobenius and $L$ either $L_p=\mathcal O(-\operatorname{round}(p/q)D-\operatorname{round}(pb)H)$ or $K_X\otimes L_p^{-1}$. There are fixed positive twists $j,j_2$ and $C_0$ such that for any perfect complex $P$ in ordinary degrees $[-1,0]$,
\[
 H^0(\mathcal H^{-1}(P)(j_2H))=0
 \quad\Longrightarrow\quad
 h^0(F^*P\otimes L)\le C_0p^3 h^0(P(jH)).
\]
Lower-case $h$ of a complex means hypercohomology dimension.

## Why it works

**CHECKED.** Finite duality makes the left side of the bound a Hom dimension from $G=F_*(K_X^{1-p}\otimes L^{-1})$ into $P$. The input lines are products of $O(p)$ fixed factors, each raising a vanishing threshold by a bounded amount via three successive presentations. Projection formula divides the twist threshold by $p$. Regularity gives $\mathcal O(-jH)^N\twoheadrightarrow G$, $N=O(p^3)$ by Riemann–Roch, with kernel $K$ generated after twist $j_2$. The obstruction to injection on Hom is from $\operatorname{Hom}(K[1],P)=\operatorname{Hom}(K,\mathcal H^{-1}(P))$, killed by the second test.

**PROVED.** Choose $A$ after the twists. For $r\ge0$ keep the slope tail quotient $Q$ of the torsion-free part of $\mathcal H^0(E)$ with ordinary slopes in $[b+A,b+A+1]$. The tilt kernel $P$ has both cohomology ranks and $d,w$ of order $O(e)$. Indeed each positive factor costs rank times $\mu-b-A$, each negative one rank times $b-\mu+A$, plus torsion degree. For $r\le0$ keep the shifted prefix of $\mathcal H^{-1}$ in $[b-A-1,b-A]$ and bound the residual quotient. Its omitted prefix has surface $h^1=O(e)$ by [curvature-count](curvature-count.md) and restriction variance.

For the residual, bound just the **image** of $N$ sections under surface restriction. Move along the numerical semicircle to $b-c,\sqrt{A^2-c^2}$ with $\max(j,j_2)+2<c<A$ and $A^2-c^2\ge-HB_0^2/H^3$. At this point all evaluation lines $\mathcal O(-tH)$ in the fixed twist interval lie in the heart with a common lower quotient-slope bound. Semistability bounds the image numerator from above. These estimates bound the image characters through degree two by $O(e)$. After untwisting, the evaluation kernel has rank $N+O(e)$, slopes bounded and nonpositive, and summed rank-weighted second moment and discriminant $O(e)$. On a very general surface, Riemann–Roch after fixed ample twist $m$ gives at least $Nh^0(\mathcal O_S(mH))-O(e)$ kernel sections. Here $h^2$ is paid by the second moment since contributing slopes are $\le-1$. Negative cohomology costs only $O(e)$ using the rank of its intersection with each stable factor in the [evaluation estimate](evaluation-rank.md). Cancel the $N$ term, remove $m$ by a curve section and telescope from a fixed negative twist with no sections. This supplies the first test. The negative slopes give the second.

**CHECKED.** For each remaining stable factor of $Q$, let $\delta=(\mu-b)^2-2w/r$. Two restrictions increase the slope variance by at most $r\delta+2r\delta$. A curve jet bound is a positive-part linear ramp in the twist. Sum it once, then apply $x_+^2\le y_+^2+2y_+(x-y)+(x-y)^2$ at the weighted mean. Sum again to obtain the leading term $H^3r(\mu-b)^3/6$ after division by $p^3$. For $0\le s=\mu-b-A\le1$, $(A+s)^3-A^2(A+s)\le(2A^2+3A+1)s$. Both $\sum rs$ and $\sum r\delta$ cost $O(e)$.

**PROVED.** Only after fixing $E$ spread the finitely many filtrations. The Frobenius slope error bounded by a fixed cotangent twist times rank minus one costs $O_E(p^2)$ after summation. The shifted dual with punctual correction has rank $-r$, same $e$ and no smaller $z$. It handles $h^2$ for $r\ge0$ and reduces negative rank to positive. Only degrees 0 and 2 contribute positively to Euler characteristic. Adams operations commute with specialization, so Riemann–Roch gives $p^{-3}\chi\to H^3 z$.

## Limits

**CITED.** Langer's restriction inequality, Cartier descent, tilt inputs and Hermitian–Einstein theory enter. I did not independently verify the spreading and base-change details. Constants depending on the object may enter only lower powers of $p$. One cannot assume semistability survives Frobenius pullback.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, no direct use.** Fixing an object before the auxiliary limit is essential. An error depending on the Wilson mesh before a simultaneous limit can absorb the whole desired estimate. The two limits would need an exact comparison at each fixed mesh.
