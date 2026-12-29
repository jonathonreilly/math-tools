---
name: Ruling out folds by equality of support and variation
does: Forces a Lipschitz profile to be affine from a convex slope bound and a lower bound on the support of each segment image.
use_when: A finite set of possible derivatives still allows piecewise reflections.
kind: rigidity
field: Metric geometry
status: proved
checked: Codex checked the positive variation argument, the limiting ray step and an elementary Euclidean special case.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/quasi-isometric-recognition-of-virtually-polycyclic-groups-September-24-2026/paper.pdf §3.1, support symmetries and §6.4, affinity criterion
found: 2026-12-28
---

## Statement

**PROVED** for the graded chart in §6. **CHECKED** formulation isolating its hypotheses. Let $G$ be a Carnot group with first layer $V$, $\pi:G\to W$ a homomorphism to a finite-dimensional real vector space whose differential maps $V$ onto $W$ (also denoted $\pi$). Use a connected open domain $\pi^{-1}(O)$ for open convex $O$. This includes Euclidean space. Let nonzero covectors $\alpha_i$ span $W^*$ and define
\[
 P(E)=\max_{m\in M}\sum_i m_i\max_E\alpha_i,\qquad p(w)=P([0,w]),
\]
with $M$ finite nonempty, every $m_i>0$ and $\sum_i m_i\alpha_i=0$ for every $m$. Let $\mathcal A$ be a finite group of linear symmetries of $P$ permuting the oriented covector rays by pullback. Let $f$ to $W$ be continuous and locally Lipschitz along horizontal lines with locally uniform bounds for unit velocities. Suppose on every compact horizontal segment $J=z\exp([0,T]v)$, $T>0$,
\[
 [f(z\exp(Tv))-f(z)]/T\in\operatorname{conv}\{A\pi v:A\in\mathcal A\},
 \qquad P(f(J))\ge T p(\pi v).
\]
Then $f=A\pi+b$ for one $A\in\mathcal A$ and constant $b$.

## Why it works

**CHECKED.** $p$ is a polyhedral norm by positivity, spanning and the zero sums. Linewise differentiation in countably many dense directions, using the linear distributional horizontal derivative, gives $M_z=B_z\pi$ since the kernel is killed. The two bounds give $p(B_zw)=p(w)$. Average a Euclidean norm squared over the finite polytope isometry group. Strict convexity forces $B_zw$ to be one of the $Aw$. A finite union of proper subspaces cannot cover $W$, so $B_z$ itself is a label.

On a generic line let $h=f|_J-f(z)$ and choose one maximizing $m$. The lower bound forces equality in
\[
 P(h(J))\le\sum_i m_i\int(\alpha_i h')_+
 \le\int p(h')=T p(\pi v).
\]
Every weight is charged. Before a scalar maximum no negative variation is possible, and after it no positive variation. The positive indicators on distinct rays are nonincreasing and their sum is constant since labels permute rays. Hence the chamber image is fixed almost everywhere along the line.

**PROVED.** Approach an extremal direction through each incident chamber. Translations of the bounded measurable label field converge in measure locally by approximation by continuous functions and Haar invariance. Apply this at pairs of times and pass to a subsequence. The image of the intersection of the closed chambers, a single ray, is fixed along almost every limiting line. Equal invariant lengths then give constant directional derivatives there. Choose spanning lifts of extremal directions plus the kernel. Each corresponding field $Y$ has $Y^2 f=0$ distributionally. CITED Hörmander regularity for their bracket-generating sum of squares gives smoothness (ordinary ellipticity in the Euclidean case). The continuous derivative in a finite set is constant.

## Limits

A derivative restriction alone admits $t\mapsto |t|$. A maximizing vector with zero entries may discard the sign change. The argument is exact, with no quantitative rigidity constant. I did not verify the complete production of the two inequalities from stationary limits.

## Tried on

- **ARGUED · Yang–Mills (2026-12-28), no direct use.** A renormalization trajectory has neither a finite symmetry orbit of slopes nor an established endpoint volume lower bound. Check the one-dimensional folded example before invoking rigidity.
- **ARGUED · Multiwell rigidity (2026-12-28), untested.** For gradient inclusions with reflection-related wells, test whether a geometric observable yields the segment lower bound on a fold crossing.
