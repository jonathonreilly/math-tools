---
name: Coherent half sums and saturation of a branch divisor
does: Produce a product of curves dominating a branched double cover by exhausting the degree of an addition map.
use_when: A Gauss fiber has four opposite pairs and candidate ramification curves can be counted exactly.
kind: construction
field: Abelian surfaces and branched covers
status: proved
checked: CHECKED by Codex on torsor translations, signed relations, parity averages, degree saturation and the residual double cover.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Algebraic-Kuga-Satake-correspondences-and-Hodge-conjectures-on-a-K3-quadratic-locus-September-30-2026/paper.pdf §§3.1 and 4.1–4.3
found: 2026-12-26
---

## Statement

PROVED, with the geometric good-locus conditions explicit. On an indecomposable principally polarized complex abelian surface $(B,H)$ take a smooth connected symmetric $D\in|2H|$ avoiding $B[2]$ with trivial translation stabilizer. Suppose its Gauss map (tangent direction) factors as the free inversion quotient followed by a degree-four pencil to $\mathbb P^1$ with no fiber of entirely even multiplicities. Let $\pi:B'\to B$ be an isogeny with a connected double cover $X$ of $B'$ defined by a square root of the pulled-back branch section of $D$ in a line bundle ($L^2\simeq\mathcal O(\pi^*D)$). Then there are smooth connected projective curves $C_1,C_2$ with a dominant generically finite morphism $C_1\times C_2\to X$. A rational polarized sub-Hodge structure of $H^2(X)$ without rational $(1,1)$ vectors injects by pullback into $H^1(C_1)\otimes H^1(C_2)$.

## Why it works

PROVED. For a regular fiber $\{\pm x_i:1\le i\le4\}$ select one point in each pair. Choose a half $h$ of the sum on one selection and subtract $p$ on flipping $p$ to $-p$. Choices form a $B[2]$ torsor. Near each puncture, taking whole clusters above one member of every limiting opposite pair gives an invariant selection. Its sum extends across the disc and has a local half. Monodromy acts by translation with a fixed point, hence trivially. Both this torsor and the parity labels extend trivially over the sphere. On the two completed parity curves $C_\pm$, add the two $h$ maps. For selections $s,t$ at one parameter the sum is exactly the sum of the points in $s\cap t$.

CHECKED. No one- or two-term signed constant relation survives movement and the stabilizer condition. A three-term one would give four by transitivity. Modulo two the coefficient matrix is $J-I$ with $J$ all ones, its own inverse in size four. Hence the integral matrix is an isogeny and cannot kill movement. Two distinct four-term relations up to sign would give a shorter one. A unique one up to sign cannot exchange with its opposite around a puncture since each allowed partition of four has a singleton. This would disconnect $D$. Thus both maps move and their images cannot be opposite translates, since tangency would force a common parameter and a one- or three-term relation. Addition is finite.

On either parity $\sum_\sigma\sigma_i\sigma_j=8\delta_{ij}$ by flipping two signs. With $dh=\frac12\sum\sigma_i dx_i$ this gives image class $[D]$ by integration of invariant two-forms. Total addition degree is $D^2=8$. A prescribed signed point occurs as the sole agreement of four opposite-parity pairs. Along each such branch both tangent images lie in the same line, so the pullback has multiplicity at least two. The valuation degree sum is eight, forcing exactly twice a divisor. Lift the two curve maps separately through $\pi$. Dividing the pulled-back root by the half-divisor leaves an étale double cover. Its character on the product splits into two restrictions, killed by separate curve covers. Trace after pullback is degree times identity. No map to the outer Tate summands survives the Hodge hypothesis.

## Limits

The total degree counts all components together. Even ramification does not trivialize the residual character. The paper proves the good locus nonempty in its family. I did not check the moduli dominance argument for that assertion. Four pairs are essential to this degree count.

## Tried on

- Hodge conjecture for products of surfaces (2026-12-26). ARGUED a way to seek curve sources. Check for a signed constant relation or any missing degree before attempting a lift.
- Yang–Mills (2026-12-26). ARGUED no such divisor or finite addition map is visible. The parity cancellation alone also holds for an abelian theory.
