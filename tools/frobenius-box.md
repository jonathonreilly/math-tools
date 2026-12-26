---
name: Centering a Frobenius restriction inside a ray class
does: Obtain a uniform additive Fourier saving for prime generators with a nonabelian restriction after subtracting their conditional density.
use_when: Three linear prime forms must meet a splitting condition that a ray class alone cannot enforce.
kind: bound
field: Analytic number theory
status: proved
checked: Codex by hand, the fixed-parameter cancellation principle and the three-factor Fourier step
source: https://hexagonmath.org/2612.08145v1 §10 Fourier estimate lemma, common main term and application to three prime values
found: 2026-12-26
---

## Statement

PROVED by the paper. Let $N/K$ be finite Galois with group $H$, $d=[K:\mathbb Q]$, $\mathfrak r$ a nonzero integral ideal, and identify $\mathfrak a=\mathfrak r^{-1}$ with $\mathbb Z^d$ by a fixed basis. Fix a narrow modulus with all real places whose ray field contains $N^{[H,H]}$. Fix a residue class $R$ modulo its finite part times $\mathfrak a$ generating locally there. For totally positive $\pi\in R$ the ideals $\pi\mathfrak r$ determine one image $u$ in $H/[H,H]$. Let $D\subset H$ be conjugation invariant with membership depending only on the cyclic subgroup generated. Let $\rho$ be the fraction in $D$ of the coset over $u$. For an unramified absolute-degree-one prime $\mathfrak p=\pi\mathfrak r$ put $B(\pi)=(1_D(\mathrm{Frob}_{\mathfrak p})-\rho)\log N\mathfrak p$, and zero otherwise. On any fixed bounded positive-volume archimedean box $\Omega$ with closure away from zero in each coordinate and positive at the real places, for each fixed $A>0$,
$$
 \sup_\theta\left|\sum_{\pi\in R\cap X\Omega}B(\pi)e^{2\pi i\theta\cdot\pi}\right|
 \ll_A X^d(\log X)^{-A}.
$$

## Why it works

PROVED. Characters counting fixed cosets $H/C$ for cyclic $C$ span the required functions by triangularity. They count degree-one lifts to $N^C$. Balanced generators there turn the additive phase into a polynomial norm phase. CITED prime and equidistribution estimates reduce large sums to major arcs. Every finer fixed ray field still intersects $N$ in the maximal abelian subfield.

CHECKED. If finitely many signed model terms have a uniform expansion on the moving arcs and their combined fixed-parameter limit is zero by centering for each denominator, numerator and real offset, their main terms cancel identically, even at parameters depending on $X$. No uniform convergence of the original qualitative limit is needed. For three weights on $Q,A_0,aQ+bA_0$ with $ab\ne0$ in $K$ acting integrally on the lattice, replace one at a time. The dual maps preserve Haar measure. Supremum times two Parseval norms $O(X^{d/2}\log X)$ costs $O(X^{2d}\log^{2-A}X)$ per replacement and leaves the density product.

## Limits

Fixed fields, congruences and boxes. I did not verify the uniform polynomial-phase estimates, the prime model comparison or all auxiliary citations. Qualitative Chebotarev alone gives no Fourier rate.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Untested as a cancellation principle only. For a common expansion of the two torus pressures, identify zero coefficients at every fixed background before varying the background with the cutoff. Kill the idea if the remainders lack a uniform absolute bound after summing over the volume. The lemma supplies no such expansion or nonabelian energy gain.
