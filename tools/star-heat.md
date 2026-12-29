---
name: Strict dissipation of triangular Gram energies
does: Integrate three Hessian costs on a plane of dependent Gaussian centers using the initial cubic energy.
use_when: Off-diagonal second derivatives obstruct a heat-flow estimate for a cyclic product.
kind: bound
field: Harmonic analysis
status: proved
checked: CHECKED by Codex, heat signs, neighboring Gram comparison, rate interval and absence of rank changes with positive weights
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-maximal-triangular-Hilbert-transform-at-the-symmetric-point-September-24-2026/paper.pdf §4 · https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Annular-variation-of-the-triangular-Hilbert-transform-at-the-symmetric-point-October-5-2026/annular-variation.pdf §4
found: 2026-12-26
---

## Statement

**PROVED** At \(u_i=ih,\ -N\le i\le N,\ h>0\), take three fixed complex arrays \(A_v\), cyclic indices modulo three. Put \(g_s(t)=(2\pi s)^{-1/2}\exp(-t^2/(2s))\), \(w_v(i)=h g_{\alpha_vs}(u_i-p_v)\), \(W_v(i,j)=A_v(i,j)\sqrt{w_v(i)w_{v+1}(j)}\), with \(s,\alpha_v>0\). Use \(R_v,T_v,\Phi,b\) of [triangle-hessian](triangle-hessian.md), and \(N_v=\mathrm{diag}((u_i-p_v)/(\alpha_vs))\). Write \(V_v=b_{T_v}(R_v^*N_vR_v)\). On \(\Pi_d=\{p_0+p_1+p_2=d\}\) integrate in any two centers with Lebesgue measure. For \(J=\int_{\Pi_d}\sum_v\Phi(T_v)\),
\[
 2\partial_s J\le\int_{\Pi_d}\sum_w
 \left[-\alpha_w+\sqrt2\,(\tfrac12\sum_v\alpha_v-\alpha_w)_+\right]V_w.
\]
In particular for any permutation of \((1,11/10,11/10)\), \(-J_s\ge c\int\sum V_w\) with \(2c=\min(1-3\sqrt2/5,11/10-\sqrt2/2)>0\).

## Why it works

**CHECKED** Write \(S_v=R_vR_v^*\), \(C_{v,w}\) for the block of \(R_v\) from neighbor \(w\), \(L_{vw}=C_{v,w}N_wC_{v,w}^*\), \(Y_{vw}=b_{S_v}(L_{vw})\), and \(Z_v\) for the polarization of these two neighbor directions under \(b_{S_v}\). Differentiate in the row variable using \(T_v\), in column variables using \(S_v\). Each is linear in the relevant densities with fixed support. The Gaussian heat equation cancels first variations. Plane integration converts each pure center second derivative to \(\partial_d^2\), also obtainable from the mixed neighbor derivative, whose integral is \(\int Z_v\). Hence the integrated contribution to \(2J_s\) is
\[
 (\sum\alpha) Z_v-\alpha_v V_v-\sum_{w\ne v}\alpha_wY_{vw}.
\]
Use \(2Z_v\le\sum_{w\ne v}Y_{vw}\). For \(R_w=[A\ B]\), compare \(T_w\le2\,\mathrm{diag}(A^*A,B^*B)\), drop the off-diagonal insertion squares and enlarge each diagonal Gram to its neighbor's \(S_v\). Inverse order gives \(\sum_{v\ne w}Y_{vw}\le\sqrt2 V_w\).

## Limits

**PROVED** For these comparable rates and \(s_0\ge h^2\), \(J(d,s_0)\lesssim\sum h^2|A_v(i,j)|^3\) summed over vertices and entries, by Gaussian mass bounds and Jensen. Extreme variance ratios can reverse a coefficient. Changing arrays requires the separate [jump estimate](mask-switches.md). I did not audit all differentiated integral majorants.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26) · Untested. Test integrated boundary heat flows using the three-star comparison only after specifying a nonabelian replacement for the center plane. If a constrained heat derivative produces an extra commutator of uncontrolled sign, this proof stops. The Euclidean estimate itself is group blind.
