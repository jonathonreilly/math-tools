---
name: Gaussian frame determinant remainder
does: Lower-bounds a random log determinant surplus by pairwise failure of orthogonality or parallelism.
use_when: A tight-frame determinant inequality loses rigidity when its scalar weights vary with correlated projections.
kind: bound
field: Convex geometry
status: proved
checked: Codex checked the feature map, pair expansion, correlation factor and independent-pair integral
source: https://arxiv.org/pdf/2612.37348 v2 §§4–5 PDF pp. 5–7, equations (7)–(11)
found: 2026-12-29
---

## Statement

PROVED. For unit vectors \(v_i\in\mathbb R^d\) with \(c_i>0,\ \sum c_i v_iv_i^T=I\), let \(\rho_{ij}=v_i^Tv_j,\ R=\sum c_i a_i v_iv_i^T\), \(a_i>0\), and \(\Gamma=\log\det R-\sum c_i\log a_i\). Put \(f(t)=|t|-1+e^{-|t|}\). Then
\[
\Gamma\ge\tfrac12\sum_{ij}c_i c_j\rho_{ij}^2 f(\log a_i-\log a_j).
\]
For standard Gaussian \(g\) in \(\mathbb R^d\), scalar standard normal density \(\varphi\) and survival function \(S\), take \(a_i=\sqrt{c_i}\,(\varphi/S)(v_i^Tg)\). Then
\[
E\Gamma\ge\left(\int_{\mathbb R}\varphi^3/S\right)
\sum_{ij}c_i c_j\rho_{ij}^2(1-|\rho_{ij}|).
\]
CITED. The first inequality is attributed to Ky. The useful addition is the distance proof coupled to Gaussian averaging.

## Why it works

CHECKED. Unit vectors \(k_s(z)=\sqrt2 e^{z-s}1_{z\le s}\) in \(L^2\) have inner product \(e^{-|s-t|}\), so \(\Psi(x)=2^{-1/2}\int_0^x k_s ds\) realizes \(f(x-y)\) as a squared distance. In an eigenbasis \(w_l\) of \(R\), \(p_{li}=c_i(w_l^T v_i)^2\) sums to one per row. Use \(t-1-\log t\ge f(\log t)\) at \(t=a_i/\sum_j p_{lj}a_j\), then minimize squared distances rowwise at the mean. In the subtracted sum of squared means add all off-diagonal squares with coefficients \(c_i(w_l^Tv_i)(w_m^Tv_i)\). Summing \(l,m\) gives the pair weights above.

For \(h=\log(\varphi/S)\) the joint Gaussian difference \(h(X)-h(Y)\) is symmetric, so dropping the constant shift decreases expected \(f\). Degree \(m\ge1\) in the Hermite expansion of \(\Psi\circ h\) pays \(1-\rho^m\ge1-|\rho|\) times its independent-pair contribution. For independent inputs, monotonicity of the hazard and simultaneous sign reversal cancel the quadratic term in the mean absolute difference. The remaining difference of two independent unit exponentials has mean absolute value one. Integrating the exponential term over \(x>y\) gives \(2\int(\varphi(y)^2/S(y))\int_y^\infty S(x)\,dx\,dy=2\int\varphi^3/S\).

## Limits

ARGUED. Perfectly parallel or orthogonal pairs pay zero. I did not check the numerical enclosure of the integral or the full simplex stability constants.

## Tried on

- ARGUED · Yang–Mills (2026-12-29), open diagnostic. Try the deterministic inequality on a Gaussian fluctuation determinant in a gauge-fixed slab. Check whether the frame and weights agree on both tori up to extensive terms. A positive surplus in each box has no sign after subtraction, and the same Gaussian bound holds for U(1).
