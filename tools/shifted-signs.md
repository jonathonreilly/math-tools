---
name: Adaptive signed rounding from diagonal Dirichlet bounds
does: Rounds prescribed coordinates with bounded history-dependent offsets while retaining final membership in a convex body.
use_when: An energy estimate is available for every positive diagonal diffusion and ordinary signs would miss a feedback term.
kind: construction
field: Geometric discrepancy
status: proved
checked: Codex checked the convex mixture, section height, shift margins and backwards induction
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Euclidean-Steinitz-Bergstrom-theorem-September-24-2026/The-Euclidean-Steinitz-Bergstrom-theorem-September-24-2026.pdf §§2–3, Signs with adaptive shifts and A section that permits shifted signed steps
found: 2026-12-26
---

## Statement

**PROVED.** Let $K\subset\mathbb R^m$ be nonempty, bounded, open, convex and centrally symmetric about 0. For every positive definite diagonal $Q$ suppose
\[
\lambda_Q(K):=\inf_{0\ne f\in H_0^1(K)}
\frac{\int_K\nabla f^TQ\nabla f}{\int_K f^2}\le10^{-4}\operatorname{tr}Q.
\]
Choose distinct ordered indices $j_1,\ldots,j_s$ and arbitrary functions $q_i:\mathbb R^{i-1}\to[-1/4,1/4]$. There are signs such that the point with $x_{j_i}=q_i(x_{j_1},\ldots,x_{j_{i-1}})+\epsilon_i$ and all remaining coordinates zero belongs to $K$.

## Why it works

The attainable upper bounds on individual derivative energies of normalized nonnegative functions form a closed convex upper set. Use compactness on a bounded domain and the mixture $\sqrt{tf^2+(1-t)g^2}$. Separation, adding small positive diagonal weights if necessary, gives one function $f$ with every $\|\partial_i f\|_2\le1/100$.

For direction $e$ set $\ell=5/2$, $I_y=\{r:|r|<\ell,\ y+re\in K\}$ and $D_s=\{y:|I_y|>2s\}$. Rearrange $f(y+re)1_{|r|<\ell}/\sqrt{2\ell}$ symmetrically in $r$. Horizontal difference quotients contract by layer cake. The mean absolute height under its squared density is the double integral over $r,r'\in(-\ell,\ell)$ of the overlap $\int\min(f(y+re)^2,f(y+r'e)^2)\,dy$, divided by $8\ell$. **CHECKED** translation bounds give overlap at least $1-2\ell/100$, hence mean at least $19/16$. The function $s\mapsto\lambda_Q(D_s)$ is increasing and convex by fiber concavity and Minkowski convexity of the energy (Brownian survival and **CITED** Prékopa). Jensen and slice Rayleigh quotients give the original energy bound on $D_1$.

Each $I_y$ there contains a closed length-two interval centered within $3/2$ of zero. Its center is within $7/4$ of every allowed shift, so one shifted sign fits. Build these domains backwards, then select signs forwards from zero.

## Limits

The direction list and final body are available in advance. Only final membership in the specified body is guaranteed. A bound for $Q=I$ alone cannot control a single narrow direction. No efficient algorithm follows.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No direct use seen. Selecting one good sign history has no control of Haar weight or the trace over histories.
- Vector balancing (2026-12-26) — ARGUED, open for prescribed prefixes in the sup norm. Test the required anisotropic energy on an axis-aligned family before handling arbitrary columns.
