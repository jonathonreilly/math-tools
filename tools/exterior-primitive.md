---
name: Repairing constraints outside a protected ball
does: Solves an exterior divergence and double-divergence system with derivative gain and no moment restrictions on the source.
use_when: A compact interior must remain unchanged but a far-field tail may carry conserved moments.
kind: construction
field: Einstein constraint equations
status: proved
checked: CHECKED by Codex for trace reversal, compact error moments, the skew correction and derivative count. Singular integral and nonlinear regularity estimates not independently verified.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Quantitative-Near-Kerr-Evolution-and-Generic-C2-Future-Inextendibility-September-23-2026/paper.pdf Appendix D, exterior right inverse and §9, protected correction
found: 2026-12-28
---

## Statement

PROVED. On \(\mathbb R^3\) write
\[
 \|w\|_{H^m_j}=\|w\|_{H^m(B_2)}+\sup_{L\ge1} L^j\|w(L\,\cdot)\|_{H^m(1<|x|<2)} .
\]
For every integer \(s\ge3\) one linear operator maps a scalar and vector \(z=(f,F)\) of finite \(H^s_4\) norm to symmetric tensors \((q,p)\) bounded in \(H^{s+2}_1\oplus H^{s+1}_2\) by \(C_s\|z\|_{H^s_4}\). If \(z\) vanishes on \(|x|<1\), so do both outputs, and
\[
 P(q,p)=(\partial_i\partial_jq_{ij}-\Delta\operatorname{tr}q,\ 
 \partial_jp_{ij}-\partial_i\operatorname{tr}p)=z .
\]

## Why it works

Solve \(-2\Delta u=f,\ \Delta W=F\) by Newton potentials. Take \(q_0=uI,\ p_0=\nabla W+(\nabla W)^T-I\operatorname{div}W/2\). Cut off by a radial \(\chi\) zero through 1.2 and one from 1.8. The error \(G=P((\chi-1)(q_0,p_0))\) is supported in the closed annulus \([1,2]\). It has zero pairing with affine scalars and Killing vectors by integration by parts on the compact primitive. This puts the moment condition only on the error.

Use an annular divergence primitive \(\mathcal D\) gaining one derivative with \(\operatorname{div}\mathcal D e=e-\zeta\int e\). To make it, partition into narrow caps where segments to a cap bump of integral one near radius \(3/2\) stay inside the annulus. For each bump \(\xi\) integrate
\((x-v)\int_1^\infty \xi(v+t(x-v))t^2dt\)
against the cap source at \(v\). Transport each bump's subtracted mass to a common bump \(\zeta\) by adding the integral of the translated bump times its path velocity.

For a moment-free vector \(F'\) form \(T_{ij}=(\mathcal D F'_i)_j,\ D_{ijk}=(\mathcal D(T_{ij}-T_{ji}))_k,\ H_{ijk}=(D_{ijk}-D_{jki}+D_{kij})/2\). CHECKED. The rotation moments give \(\int(T_{ij}-T_{ji})=0\). Then \(H_{ijk}=-H_{ikj}\) and \(H_{ijk}-H_{jik}=D_{ijk}\), so \(S_{ij}=T_{ij}-\partial_kH_{ijk}\) is symmetric with divergence \(F'\). Return \(S-I\operatorname{tr}S/2\).

For the scalar \(f'\), \(Y=\mathcal D f'\) has zero integral by the first moments. Add \(\partial_j(C_{ij}\zeta)\) with \(C_{ij}=-\int(x_iY_j-x_jY_i)/2\). This preserves divergence and cancels rotational moments. Apply the vector construction to the corrected \(Y\). Subtract the resulting annular pair for \(G\) from \(\chi(q_0,p_0)\).

## Limits

The outer tail can change asymptotic charges. Requiring compact output would restore the moment obstruction. The nonlinear application also assumes a small base weighted norm and smooth decaying data. This statement only covers the displayed linear system.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. A test for localized Gauss-law corrections would be to identify a covariant replacement for the vanishing adjoint moments. On a torus there is no infinity to carry net charge. Failed as a literal exterior construction.
- Localized vacuum gluing — ARGUED. Test preservation of specified asymptotic charges before imposing that stronger target.
