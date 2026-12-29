---
name: Dimension-free Hellinger speed for bounded affine noise
does: Bounds the change of a whole product noise law after a simultaneous affine deformation.
use_when: Pointwise density ratios are unbounded at the edge of compact support and a coordinatewise sum is too large.
kind: comparison
field: Probability and measured group theory
status: proved
checked: Codex computed all covariance terms and an explicit speed constant by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-Infinite-Finitely-Presented-Simple-Amenable-Group-September-23-2026/paper.pdf §4.3, square-root density speed and whole-field comparison
found: 2026-12-28
---

## Statement

**PROVED** with an unspecified dimension-free constant. Let $\xi\in\mathbb R^d$ have independent coordinates of density $f^2$, with $f$ even, nonnegative, smooth, supported in $[-1,1]$, positive inside and $\int f^2=1$. For a $C^1$ path $Y_t=\mu_t+T_t\xi$, $0\le t\le1$, with real invertible matrices of positive determinant, put $p_t=\operatorname{law}(Y_t)$ in density notation, $L=T_t^{-1}\dot T_t$, $v=T_t^{-1}\dot\mu_t$. Write $J=\int(f')^2$, $m_2=\int x^2 f^2$, $D=\int x^2(f')^2-1/4$. Then
\[
 \|\partial_t\sqrt{p_t}\|_2^2
 =J\|v\|^2+D\sum_iL_{ii}^2
 +\sum_{i<j}\left[Jm_2(L_{ij}^2+L_{ji}^2)+\tfrac12 L_{ij}L_{ji}\right].
\]
**CHECKED** exact version. Thus $C_f^2=\max\{J,D,Jm_2+1/4\}$ works in the upper bound $C_f^2(\|v\|^2+\|L\|_{\rm HS}^2)$. Integrate the speed to bound $\|\sqrt{p_1}-\sqrt{p_0}\|_2$ and total variation (half the $L^1$ distance).

## Why it works

**CHECKED.** Pull the square-root density back along the affine map, retaining the square root of the Jacobian. Up to overall sign its derivative in these coordinates is the product square root times
\[
 \sum_i v_i a_i+\sum_i L_{ii}(\xi_i a_i+1/2)
 +\sum_{i\ne j}L_{ij}a_i\xi_j,\qquad a_i=f'(\xi_i)/f(\xi_i).
\]
Integration by parts gives $\mathbb E a=0$, $\mathbb E\xi a=-1/2$. Parity separates translation from dilation. Each off-diagonal term is centered in both coordinates. The reversed pair has covariance $1/4$, accounting for the half in the formula. No dimension times trace loss survives.

**PROVED** useful specialization. For $T_0,T_1\succeq I$ symmetric, let $\Delta=T_1-T_0$, $h=\mu_1-\mu_0$. Linear interpolation costs at most
\[
 C_f\left[\|\Delta\|_{\rm HS}+(1+\|\Delta\|_{\rm op})\|T_0^{-1}h\|_2\right].
\]
Indeed $T_t^{-1}h=(I-tT_t^{-1}\Delta)T_0^{-1}h$. A common independent background can be discarded. A common observation channel can only decrease the distance by Cauchy–Schwarz.

## Limits

An operator norm alone misses accumulation across independent directions. The scalar density is fixed across coordinates. This formula does not justify an affine approximation to dependent physical noise. The sign of a thresholded sample is one possible observation, with a loss of information.

## Tried on

- **CHECKED · Yang–Mills (2026-12-28), conditional reduction, open estimate.** For two starts of a half-slab, try to realize the conditional endpoint laws as two affine input laws followed by a common random map. Charge the mean in the inverse matrix norm. A start-dependent decoder without an error bound invalidates that comparison. See [the quantitative test and example](../work/transfer.md).
- **PROVED · Amenability of polygon exchanges (2026-12-28), worked in §4.** Apply to reordered coordinates with a common independent exterior and threshold after comparison. The [averaging construction](coherent-averaging.md) pays the total cost.
