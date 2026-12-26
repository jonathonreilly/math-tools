---
name: Recovering all spin multiplicities from one correspondence
does: Generate every rational Clifford target map from a single nonzero two-factor map using independent weight-one operations.
use_when: A vector occurs once per allowed spin pair but the available witness has unknown multiplicities.
kind: algebraic
field: K3 surfaces and representation theory
status: proved
checked: CHECKED by Codex on the weight spread, multiplicity, two orientations, flip sign and rational descent.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Conditional-Reduction-for-Algebraic-Kuga-Satake-Correspondences-September-10-2026/paper.pdf §§2–4, especially §4.3 and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Algebraic-Kuga-Satake-correspondences-and-Hodge-conjectures-on-a-K3-quadratic-locus-September-30-2026/paper.pdf §7.3
found: 2026-12-26
---

## Statement

PROVED. Work over $\mathbb Q$. Let $V$ be polarized of K3 type (weight two, $h^{2,0}=h^{0,2}=1$), with Hodge group the full $\mathrm{SO}(V,q)$. Give the full even Clifford algebra $W=C^+(V,q)$ the weight-one structure by left spin lift of the period circle. The following are two distinct cases.

* For signature $(2,6)$, let $f:V\to U_1\otimes U_2$ be any nonzero Hodge map with $U_i$ polarizable of types $(1,0),(0,1)$. All of $\mathrm{Hom}_{HS}(V,W\otimes W)$ is the rational span of $(a\otimes b)f$ and their ordinary flips, for rational Hodge maps $a:U_1\to W,b:U_2\to W$. If $V\subset H^2(M)$ for a smooth projective complex surface, $U_i=H^1(C_i)$ for smooth projective curves, and a rational codimension-two cycle induces $f$, all these maps are induced by such cycles to $A^2$, $H^1(A)=W$.
* Let $V=h^\perp$ for a primitively amply polarized complex K3 surface $S$, of signature $(2,19)$ on $V$. Given a rational codimension-two cycle on $S\times B$ inducing a nonzero $V\to H^2(B)$, $B$ abelian, take $f$ by pulling back under addition and retaining bidegree $(1,1)$ in the **two factors**. The same span, without needing flips, gives all rational Hodge maps into either choice of full Clifford parity in each slot. All are algebraic on abelian realizations. The input cycle remains a hypothesis.

## Why it works

PROVED using CITED highest-weight theory. Split the orthogonal simple Lie ideal off the joint reductive Hodge Lie algebra. On a highest weight $\lambda$ the orthogonal part of the circle generator has extremes $\pm2\lambda_1$. A commuting shift cannot compress width $4\lambda_1$ into $\{1,-1\}$. This leaves only trivial and spin types, with zero shift on spin. Thus rational intertwiners to the Clifford target are Hodge maps. Their complexification gives **all** maps on multiplicity spaces by rational linear equations.

CHECKED. In rank 21 the even exterior algebra contains the vector once, in degree 20. Fix a unit vector and flip pairs of the other coordinates. An invariant monomial uses none or all of those coordinates, and the scalar cannot receive a vector. In rank eight, opposite half-spins give $8+56$ (vector and third exterior power), equal signs give $1+28+35$ with no vector. Each sign has eight target copies, hence $2\cdot8^2=128$ parameters. Pick one nonzero coefficient of the witness on an allowed pair. Two matrix units selecting it produce any target elementary tensor up to that coefficient. Flip for the other orientation. The graph exchanging abelian factors acts by **minus** flip on degree-one pairs, so negate the graph. The rational span suffices because a rational matrix has unchanged rank over $\mathbb C$. CITED weight-one algebraicity, via divisors for curves or homomorphisms for abelian varieties, implements the maps.

## Limits

Diagonal operations $a=b$ can preserve skew symmetry forever. The two actions must be independent. At a smaller Hodge group the width and multiplicity argument needs replacement. No conditioning or uniform bound on the coefficients follows. I did not verify the geometric construction of a witness by this calculation.

## Tried on

- Kuga–Satake conjecture (2026-12-26). ARGUED open for the general input. On the full polarized chart it suffices to find any qualifying nonzero map. Test its action on the period line before seeking an exact normalization.
- Yang–Mills (2026-12-26). ARGUED failed as a way to promote a scalar gap by symmetry alone. In a repeated singlet sector the group acts trivially on multiplicities. Even two copies with transfer eigenvalues $1/2$ and $1-\epsilon$ admit a probe seeing only the first. Independent matrix units would also have to preserve the spectral bound. CHECKED a different use of independent slots for two tests on alternating links in [line-holonomy](line-holonomy.md). A matching invariant insertion is already expensive to separate.
