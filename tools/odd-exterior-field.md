---
name: Polynomial approximation preserving infinitely many moment zeros
does: Enlarge a smooth planar domain by prescribed small area while enforcing odd-moment cancellation exactly.
use_when: An inverse potential is locally solvable but approximating the boundary would spoil infinite constraints.
kind: construction
field: Complex analysis and inverse potential theory
status: proved
checked: CHECKED by Codex for gluing, symmetry, coefficient extraction and the area obstruction
source: https://arxiv.org/pdf/2612.41371 · Theorems 1.2–1.3, Lemmas 3.1–3.2 and 4.6, §§4–5, pp. 7–14
found: 2026-12-26
---

## Statement

**PROVED.** Let $A$ be a smooth Jordan domain containing zero. Assume $\widehat{\mathbb C}\setminus(\overline A\cup(-\overline A))$ is connected and $m_k(A)=\pi^{-1}\int_A z^k\,dA(z)=0$ for every odd $k$. For every sufficiently small $t>0$ there is a polynomial $g$ univalent in a neighborhood of the closed unit disk, $g(0)=0$, $g'(0)>0$, such that $G=g(\mathbb D)$ contains $A$, has excess area $\pi t$, and $m_k(G)=0$ for every odd $k$.

## Why it works

**CHECKED.** The Cauchy transform $C_A(w)=\pi^{-1}\int_A(w-z)^{-1}dA(z)$ has Laurent coefficients $m_k$ at powers $w^{-k-1}$. Odd moments zero means an odd exterior field. Fields for $A,-A$ agree at infinity and glue on the **union** of their exteriors by connectedness of the intersection. This union is simply connected by van Kampen.

**CITED** short-time Hele–Shaw injection gives an analytic larger domain with field $C_A+t/w$, leaving a collar around $\overline A$. In $u=1/w$ use Runge approximation on the inverted union. Correct the linear coefficient to $m_0+t$ before taking the odd part. Both evaluation points remain in the approximation domain. **PROVED** Lemma 3.2, using a cited inverse-potential reduction, solves for the nearby conformal map from the polynomial exterior field. The boundary relation $\bar g=R(g)+h$ with $h$ holomorphic inside makes all Fourier modes of $g$ beyond the pole order vanish. Collar control preserves inclusion.

## Limits

Connected common exterior enables gluing. There is no effective degree estimate. To retain asymmetry choose $\pi t$ smaller than the area of a disk contained in $(-A)\setminus A$, since a symmetric enlargement would contain that disk. I did not independently reconstruct the inverse-potential operator.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** No direct use. As a caution, exact matching of infinitely many moments of a restricted kind need not identify an underlying object.
- **PROVED · Inverse potential nonuniqueness (2026-12-26).** §4 supplies the asymmetric smooth seed. It removes an off-center disk and channel, compensating the moving channel by a reflected sink. Pulling the sink integral back to a fixed thin channel gives a Lipschitz factor proportional to its area. The enlargement then preserves asymmetry.
