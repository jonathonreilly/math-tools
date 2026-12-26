---
name: Matched damping of a singular cross interaction
does: Replace three logarithmic interactions by one negative moment square while tracking the cost of missing diagonals.
use_when: A pure power kernel couples to a cosine kernel and a common endpoint is singular.
kind: bound
field: Logarithmic potential theory
status: proved
checked: CHECKED by Codex by deriving a finite-size inequality with explicit diagonal and damping costs. Trial-function maxima not replayed.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Catalans-constant-is-irrational-September-24-2026/paper.pdf (§6, regularization of the power and cosine kernels, especially the second square) https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Catalans-constant-is-irrational-September-24-2026/build/sections/energy.tex#L76-L228
found: 2026-12-26
---

## Statement

**PROVED** Take \(n\ge1,\ -1<x_i<1,\ 0<s_i<1,\ 0<e<1/8\). Write \(T_k(\cos\theta)=\cos(k\theta)\), \(\rho_i=1-e(1-x_i),\ \sigma_j=1-e\sqrt{1-s_j}\) and
\[
 B_k=n^{-1}\sum_i(\rho_i x_i)^k,\qquad
 C_k=n^{-1}\sum_j\sigma_j^k T_k(s_j).
\]
Write \(\langle\cdot\rangle\) for the average over all ordered pairs and \(\langle\cdot\rangle_{\ne}\) for the sum over distinct indices divided by \(n^2\). The paper's regularized full interaction equals \(-\log2-\tfrac12\sum_{k\ge1}(B_k-2C_k)^2/k\).

**CHECKED** More explicitly, for the original interaction
\[
 I=\tfrac12\langle\log(1-xx')\rangle_{\ne}
 +\langle\log|s-s'|\rangle_{\ne}
 -\langle\log(1-2xs+x^2)\rangle
\]
one has
\[
 I\le-\log2-\tfrac12\sum_{k\ge1}(B_k-2C_k)^2/k+11e
 +\frac1{n^2}\sum_i\left[
 -\tfrac12\log(1-\rho_i^2x_i^2)+\log2-2\log(1-\sigma_i^2)\right].
\]
Interpret \(\log0=-\infty\) in the repulsive terms.

## Why it works

Replace \(x\) in the power term by \(\rho x\). For \(s_i=\cos\theta_i\), replace \(\log|s_i-s_j|\) by \(-\log2+\sum_\pm\log|1-\sigma_i\sigma_j e^{i(\theta_i\pm\theta_j)}|\). In the cross term replace \(x_i\) by \(\rho_i\sigma_j x_i\). The three power series then give coefficients \(-B_k^2/2,-2C_k^2,2B_k C_k\) divided by \(k\). A trial \(v_k\) may linearize the result via \(-a^2/2\le v_k^2/2-v_ka\) for \(a=B_k-2C_k\).

## Limits

**CHECKED** Opposite signs cost at most \(4e\) before halving the power term. Each cosine pair costs at most \(-2\log(1-e)<3e\) by \(|1-rz|^2\ge r|1-z|^2\) on the circle. For \(a=1-x,\ b=\sqrt{1-s}\) the cross distance squared is \(a^2+2xb^2\). Its distance changes by at most \(e|x|(a+b)\), at most three times \(e\) times the original distance by splitting at \(x=0,1/2\). This costs at most \(6e\) in the logarithm. The omitted damped diagonals give the displayed correction. It need not vanish uniformly without endpoint weights. Constant damping in the cross term fails as \(x,s\to1\).

## Tried on

- **ARGUED** Yang–Mills (2026-12-26), candidate for a signed interaction after gluing. Demand the same damping of each boundary mode in its self and cross terms. Check the two-by-two coefficient matrix and the sum of self costs first. A positive direction or a divergent unabsorbed diagonal kills this route. See coverage for the exact SU(2) character check.
- **ARGUED** Irrationality of \(\zeta(5)\), open. A moment determinant would need a negative semidefinite coefficient matrix at every frequency and endpoint weights paying the missing diagonals.
