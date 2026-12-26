---
name: Two-sided interpolation from a cross
does: Estimate a two-variable solution on a missing product from separate observations with exponent sum above one.
use_when: One variable at a time is observable and inverting either restriction separately is unstable.
kind: local-to-global
field: Elliptic inverse problems
status: proved
checked: CHECKED by Codex via a dyadic Hilbert-space proof and a finite tensor counterexample at equality. The geometric continuation theorem was not fully audited.
source: https://github.com/openai/math/blob/25d68c071b/preprints/Smooth-Anisotropic-Uniqueness-in-the-Calderon-Problem-from-One-Boundary-Patch-September-24-2026/paper.pdf §3.2–3.3, extension from a cross | https://github.com/openai/math/blob/25d68c071b/preprints/Determination-of-a-metric-and-a-unitary-connection-from-one-boundary-patch-October-5-2026/paper.pdf §3.1–3.2, systems and product criterion
found: 2026-12-22
---

## Statement

**PROVED** On bounded connected coordinate domains $D_i$, let $L_i=-\Delta_{g_i}I+C_i^a\partial_a+D_i^{(0)}$ have smooth metric and smooth matrix coefficients on finite-dimensional Hermitian fibers. Let $S_i,O_i$ be nonempty open sets compactly contained in $D_i$. Assume for all square-integrable $L_i$-solutions
\[
 \|w\|_{O_i}\le C_i\|w\|_{S_i}^{\gamma_i}\|w\|_{D_i}^{1-\gamma_i},
 \quad 0<\gamma_i<1,\qquad \eta=\gamma_1+\gamma_2-1>0.
\]
Norms are $L^2$. Consistent product solutions on $D_1\times S_2$ and $S_1\times D_2$ with norms $M_1,M_2$ extend to $O_1\times O_2$, agreeing on overlaps. Each equation acts on its own tensor index. On compact subsets all fixed-order derivatives cost at most a constant times $M_1+M_2$ by interior elliptic regularity.

**CHECKED · Quantitative variant.** For the product norm on the output one may take
\[
 \frac{2^{1-\gamma_2}C_1 C_2}{\sqrt{1-2^{-2\eta}}}
       M_1^{\gamma_2}M_2^{1-\gamma_2}.
\]
For a given finite tensor $F\in H_1\otimes H_2$ this also bounds $\|(T_1\otimes T_2)F\|$ when $S_i$ means a linear injective contraction $R_i$ on a finite-dimensional Hilbert domain, $O_i$ a linear map $T_i$, the same interpolations hold for all vectors, and $M_1=\|(I\otimes R_2)F\|$, $M_2=\|(R_1\otimes I)F\|$.

## Why it works

**PROVED** Restrict the first solution space to $S_1$. Interior compactness and unique continuation give singular vectors $w_j$ orthonormal on $D_1$, with $w_j/\mu_j$ orthonormal on $S_1$, $0<\mu_j\le1$. Expand the first arm in $w_j$. Continue coefficient $b_j$ using the second arm by contracting it on $S_1$ against $w_j/\mu_j^2$. This costs $\mu_j^{-1}$. Compatibility identifies the coefficients on $S_2$. Against any vector orthogonal to the closed span of the restrictions, the second arm vanishes by unique continuation in variable two. Thus its expansion recovers the entire arm. The paper sums powers $\mu_j^\eta$ by interior regularity.

**CHECKED** Instead collect $2^{-k-1}<\mu_j\le2^{-k}$ into a tensor $F_k=\sum w_j\otimes b_j$, $k\ge0$. Write $a_k,b_k'$ for the norms of the two corresponding arm blocks. Their squared sums are $M_1^2,M_2^2$ by orthogonality. Then $\|F_k\|\le 2^{k+1}b_k'$. Interpolate in variable two while retaining the first index in $D_1$. This works for vector coefficients by summing squares and using Hölder. On the entire first-index band the output map has norm at most $C_1 2^{-k\gamma_1}$. Thus the output block costs at most
\[
 2^{1-\gamma_2}C_1C_2\,2^{-k\eta} a_k^{\gamma_2}(b_k')^{1-\gamma_2}.
\]
Cauchy–Schwarz in $k$ and Hölder give the displayed constant. Each overlap agrees by the orthogonal arm expansions and restriction. Distributional equations pass through the convergent series. No estimate on the number of modes per band enters.

## Limits

**CHECKED** For $R_i=\epsilon I,T_i=\epsilon^{\gamma_i}I$ on one dimension, output divided by an arm norm is $\epsilon^\eta$. Thus below threshold a uniform linear bound fails. Exponents and constants must apply simultaneously to all linear combinations. Separate estimates on basis vectors are insufficient.

**CHECKED · Sharpness for the abstract problem.** Even equality fails without more structure. On $\ell_2^N$ use $Re_k=2^{-k}e_k$ and $T_\gamma e_k=2^{-\gamma k}$ in a scalar target, $1\le k\le N$. These obey the assumed interpolation with constants independent of $N$. For $u\ne0$ split at $m=\lfloor\log_2(\|u\|/\|Ru\|)\rfloor$. Cauchy–Schwarz bounds the two sums by a constant depending only on $\gamma$ times $2^{(1-\gamma)m}\|Ru\|$ and $2^{-\gamma m}\|u\|$ respectively. Both have the required bound. Take $F=\sum_{k=1}^N c_k2^k e_k\otimes e_k$, $\sum c_k^2=1$. Both arms have norm one but the output is $\sum_k c_k 2^{-\eta k}$. At equality take $c_k=1/\sqrt N$ to obtain $\sqrt N$. Above threshold take $c_k$ proportional to $2^{-\eta k}$ to see the same inverse square-root divergence as in the upper bound when $\eta\downarrow0$ with exponents away from zero and one. This is a test of the Hilbert hypotheses, with no claim of a geometric counterexample.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), open, worth testing.** For a centered two-boundary transfer tensor, take $R_i$ to be observation of a thicker region or conditional expectation onto measured marks, $T_i$ the intended intermediate prediction. First look for a gauge-invariant mode invisible to $R_i$ yet visible to $T_i$ (fatal), then test single modes and mixtures as the mesh shrinks. Work on a justified injective subspace or quotient. Even if $\gamma_1+\gamma_2>1$ uniformly, small arm norms still need a Wilson-specific proof. A free abelian semigroup also has interpolation.
- **ARGUED · Partial-data Calderón stability (2026-12-22), untested.** Look for stripes of data with an exponent margin. Noise breaking exact agreement requires a separate repair estimate.
