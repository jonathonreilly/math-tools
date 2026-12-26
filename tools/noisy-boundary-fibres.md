---
name: Gaussian smoothing on omitted boundary directions
does: Bounds the prediction error after projecting boundary data onto a few retained coordinates.
use_when: A noisy observation has conditional curvature only along the directions to discard.
kind: bound
field: Probability and constructive field theory
status: proved
checked: Codex checked the Hessian identity and conditional variance decomposition by hand. No proof replay.
source: https://mathpreprints.org/BKLBZ.GBSDP/ §4, prediction proof, finite-dimensional step
found: 2026-12-26
---

## Statement

**PROVED.** Let $X$ be a bounded random vector in Euclidean space, $f(X)\in L^2$ real, $Y=X+k^{-1/2}G$, $k>0$, with $G$ independent standard Gaussian. For an orthogonal projection $\Pi$, suppose $E\operatorname{Var}(f\mid Y)\le A/k$, $\|\nabla E(f\mid Y=y)\|\le B$ and $-\nabla^2\log p_Y(y)\succeq ckI$ as quadratic forms on $\ker\Pi$ for every $y$, with $c>0$. Then
$$
 E\operatorname{Var}(f\mid\Pi X)\le(A+B^2/c)/k.
$$

## Why it works

**CHECKED.** Differentiating the convolution gives $-\nabla^2\log p_Y=kI-k^2\operatorname{Cov}(X\mid Y)$. Apply Brascamp–Lieb to the conditional law on each fibre of $\Pi Y$ and add the error given $Y$. Given $\Pi X$, simulate $\Pi Y$ and average the predictor to remove its randomization.

## Limits

**CHECKED.** An omitted Gaussian coordinate of prior variance $v$ requires $kv\le(1-c)/c$ by its posterior variance. A binary sign of magnitude $a$ has variance $a^2$ at observed value zero even if this observation is rare. Weighted coordinates must first be orthonormalized.

## Tried on

- Yang–Mills mass gap (2026-12-26). **ARGUED · open.** Retain patch variables and any sign causing posterior ambiguity. Test the worst omitted covariance and $k\operatorname{Cov}(f,X\mid Y)$ separately. A single unresolved sign with $ka^2>1-c$ fails the uniform test.
