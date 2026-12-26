---
name: An invariant convex set from common supports
does: Turn a continuous return on extremal directions into a fixed direction when scalar errors are precompact.
use_when: The extremizers lie on a sphere and the return contracts only after controlling a few bounded observables.
kind: rigidity
field: Banach space geometry
status: proved
checked: Codex checked the hull induction, diameter estimate and the spatial translation test by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-positive-solution-to-Tingleys-problem-September-23-2026/paper.pdf §4, alignment proposition, and Appendix A, condensing maps
found: 2026-12-26
---

## Statement

PROVED (abstracted from the proof). Let E be a nonempty closed subset of the unit sphere of a real Banach space and $g:E\to S$ continuous into that sphere. Call unit vectors linked when one norm-one linear functional takes value 1 on both. Suppose for each $v\in E$

1. $v,g(v)$ are linked, and every unit vector linked to $g(v)$ belongs to E.
2. For $v,v'\in E$,
$$
 \|g(v)-g(v')\|\le q\|v-v'\|+d(a(v),a(v')),
$$
where $0\le q<1$ and a takes values in a totally bounded metric space.

Then E contains a nonempty closed convex g-invariant set and g has a fixed point there. No convexity of E or separability of the ambient space is required.

## Why it works

CHECKED. Start from $v_0\in E$. Choose a strictly positive convex combination $b_n$ of the current list and append $v_{n+1}=g(b_n)$. The common support of $b_n,v_{n+1}$ must take value 1 on *each* old vector. Hence the enlarged convex hull is still on the sphere and linked to $v_{n+1}$. Schedule every rational convex combination of an initial segment arbitrarily late, mixing in a vanishing positive fraction of the uniform distribution on the current list. Then the $b_n$ are dense in the closed hull, giving invariance by continuity.

Refine a finite diameter-$\delta$ cover by pulling back a finite diameter-$\eta$ cover of the observations. Image diameters are ≤ $q\delta+\eta$. Let $\eta\downarrow0$, then infimize over covers. PROVED in Appendix A. Darbo's theorem yields a fixed point since the Kuratowski measure of noncompactness contracts.

PROVED in §4. For an onto sphere isometry f and $0<t<1$, take $x=ty+pv$ on the sphere, $f(x)=tf(y)+sw$ with unit w, and the opposite contact $f(z)=tf(y)-uw$. Set $r=\|ty-z\|$, $g(v)=(ty-z)/r$. On directions attaining a positive global absolute radial defect with $s-p=M$, the inequalities $s+u\le p+r,\ r-u\le M$ force equality and the common support. Substituting any linked direction gives $p'+r\le s'+u$, propagating extremality. Comparing the two normalized pairs costs $up/(rs)\le(1-M/(1+t))^2$ on directions, plus at most $2(|\Delta u|+|\Delta p|)/(1-t)$. The two radii range in a compact rectangle.

## Limits

The scalar cover size need not be uniform. This gives neither a pointwise contraction nor trace control. At $M=0$ the strict gain disappears. I did not formalize the Banach argument.

## Tried on

- CHECKED · Yang–Mills (2026-12-26) · The [finite translate test](../work/openai/b32/translation-test.md) replaces the sphere estimate below by counting exceptional directions. Its spacing and time step are fixed in physical units. This is my adaptation of the diameter step. No Wilson bound was obtained.

- CHECKED · Yang–Mills (2026-12-26) · Worked as a conditional reduction of the full-phase operator test S1f. Write $T=e^{-\tau H}$ on the orthogonal complement of the vacuum in a reconstructed phase. Suppose spatial unitaries $U_j$ commute with T and tend weakly to zero there. If $\|Tv-Tw\|\le q\|v-w\|+d(a(v),a(w))$ on the unit sphere with totally bounded observations and $q<1$, fix v and select a subsequence on which $a(U_jv)$ is Cauchy. For late i and much later j the two squared distances tend successively to $2\|Tv\|^2$ and 2 by weak convergence. Hence $\|T\|\le q$. This uses only the diameter step. A single mode packet with ratio above q kills the estimate, even with arbitrarily many precompact errors. ARGUED · Open on Wilson data. Test separated translates of gauge-invariant packets first, at fixed physical time. A norm bound of this kind on the whole sphere is already as hard as S1f, and finite-volume compactness alone is vacuous.
