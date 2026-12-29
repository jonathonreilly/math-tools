---
name: Sparse and dense Fourier tests for product shifts
does: Bounds one cyclic displacement in an ℓ₁ image by a simultaneous shift and averaged coordinate moves.
use_when: Several independent periodic motions combine into a cheap translation but one component remains geometrically far.
kind: comparison
field: Metric embeddings
status: proved
checked: Codex checked the two multiplier regimes and the normalization of slice maps
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Edit-Distance-in-l1-Matching-Bounds-up-to-Constants-in-the-Exponent-September-27-2026/paper.pdf §§2–3, Prime-product displacement inequality and The averaged analytic recurrence
found: 2026-12-26
---

## Statement

**PROVED.** Let $G=\prod_{j=1}^b G_j$ be a finite product of finite abelian groups. Let $v_j$ in factor $j$ have distinct prime orders $p_j\in[P,2P]$, $P\ge1$. Set $\tau=\sum v_j$ and $V(z)=\mathbb E_{x\in G}\|F(x+z)-F(x)\|_1$ for any $F:G\to\ell_1$. For integers $h\ge1$ and $u$,
\[
V(uv_1)\le(2P)^{2h}V(\tau)+\frac2h\sum_{j=1}^b\mathbb E_{a\bmod p_j}V(av_j).
\]
The expectations are uniform. Permuting coordinates gives the same conclusion for any distinguished factor.

## Why it works

Write distances as positive sums of cut distances by thresholding coordinates. On a cut the absolute difference is a square. Fourier expansion on cosets of the product of the shift subgroups reduces the claim to squared character differences. **CHECKED** if the distinguished frequency vanishes the test costs zero. Otherwise, with $r<h$ nonzero components, $\sum\lambda_j/p_j$ is nonintegral by reduction modulo any active prime after clearing denominators. Its distance to the integers is at least $(2P)^{-h}$. Thus the simultaneous multiplier after weighting is at least 16, against a target at most 4. For $r\ge h$ the averaged tests contribute $4r/h$.

To iterate an averaged hypothesis with child fraction $\omega_j>0$, use $x\mapsto\bigoplus_{y\in\prod_{\ell\ne j}G_\ell}F(x,y)/(\omega_j\prod_{\ell\ne j}|G_\ell|)$. All child displacements are divided by $\omega_j$ exactly. If their inherited bound is $Q$, $\sum\omega_j=1/2$ and the simultaneous shift costs $2/L$, the next bound is $2(2P)^{2h}/L+Q/h$.

## Limits

The simultaneous coefficient is large. The source uses $b=100k$, $P=b^2$, $h=b/10$, $L=P^{b/2}$, repeats the distinguished slot $b$ times and separates rows with equal-length markers. The row shift costs two rows while a nonzero offset below $L$ cannot absorb half the distinct periods. Repeated periods allow cancellation already for two active frequencies. No pointwise comparison of displacements follows.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, failed as a direct route. SU(2) center twists have repeated order two. Two equal parity characters cancel under the simultaneous shift. An arbitrary choice of abelian prime shifts would also lack a group-specific gap mechanism.
