---
name: Heavy-shell removal by comparison of normalized actions
does: Decouples a region with a large penalty uniformly at fine mesh using one common integration domain and a comparison modulo constants.
use_when: Killing an exterior field works at fixed mesh, but interchange with the continuum limit is missing.
kind: multiscale
field: Scalar electrodynamics
status: proved
checked: Codex checked the ratio bound, order of choices and slit argument. Did not rederive the uniform multiscale estimates in §§24–25.
source: https://hexagonmath.org/pdf/2611.00369v2 §§21–25, Theorems 23.9–12 pp. 222–225, 24.5 p. 231 and 25.11 pp. 254–256.
found: 2026-12-22
---

## Statement

**PROVED · sufficient form.** At spacing $\epsilon$ let $\Psi_K(z)$ be normalized source functionals, $0\le K\le\infty$, holomorphic near $|z|\le2$, bounded there by $B$ independent of $\epsilon,K$. Assume $\Psi_K(x)\to\Psi_\infty(x)$ for real $|x|\le1$ at each fixed mesh. For each small stopping scale $s$ and every sufficiently fine mesh, uniformly in $K\ge K_0(s)$ and $|x|\le1$, require positive ratios
\[
 J_K(x)=\frac{\int_E e^{-S_K(b;x)}d\mu(b)}{\int_E e^{-S_K(b;0)}d\mu(b)},\quad
 (1-b_s)e^{-2a_s}J_K(x)\le\Psi_K(x)\le e^{2a_s}J_K(x)+b_s,
\]
with finite positive integrals, common $E,\mu$, $a_s,b_s\ge0$ tending to zero, $b_s\le1/2$. For all finite $K'\ge K\ge K_0(s)$ require
$\sup_{b,x}|S_{K'}(b;x)-S_K(b;x)-c_{K',K}|\le r_s(K)$ with $c$ independent of both field and source, $r_s(K)\to0$ for fixed $s$.

Put $J_*=2e^{2a_s}B$, $m_s=J_*(e^{2a_s}-e^{-2a_s}+b_s)+b_s$. Then
\[
 |\Psi_K(i)-\Psi_\infty(i)|
 \le(2B)^{1-\omega}\left(2m_s+J_*(e^{2r_s(K)}-1)\right)^\omega
\]
where $\omega>0$ is harmonic measure of $[-1,1]$ at $i$ in the radius-two disk slit along that interval.

## Why it works

**CHECKED** Cross-multiply the two capped ratios. On $E^2$ the common constant cancels pointwise and the integrand ratio lies between $e^{\pm2r_s(K)}$. The sandwich gives $J_K\le J_*$ and error $\le m_s$. Send $K'\to\infty$ at fixed mesh, then apply the two-constants theorem to the difference on the slit disk. For a target error choose the geometry, then $s$, then finite $K$, then take the mesh limit.

**PROVED** CP places the sharp exterior mass in the scalar covariance at every scale. Differentiation in that mass gives one insertion, a determinant tail and a background term. The paper groups graphs before the Ward cancellation. A smooth wall above the sharp one is comparable by monotonicity. If its limiting value is $W$ and the dead-shell observable has limsup at most $Z+\delta$, a liminf of the finite-minus-dead tail at most $\eta$ suffices to get $W\le Z+\delta+\eta$. Taking an infimum over admissible walls recovers the desired state when the reverse inequality is available.

## Limits

**CHECKED** The fixed-mesh limit alone is inadequate, as $1/(1+\epsilon K)$ shows. A moving cap changes the argument. Omitting a source-dependent constant is invalid. A smooth limiting wall suffices even if the intermediate sharp wall has no continuum limit.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), open for auxiliary fields only.** Test a gauge-invariant penalty on constrained variables. Check first whether integrating out the region leaves a field-dependent boundary determinant or a different cap for each mass. No scalar wall or monotonic ordering is supplied in pure Wilson theory. The dropped constant can contain the entire box defect.
- **ARGUED · Scalar QED₃ Wick sector (2026-12-22), open at the exceptional couplings.** The uniform complex bound and sign margin must survive there.
