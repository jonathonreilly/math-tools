---
name: Rigidity of additive Gaussian residual maps
does: Classify all observationally equivalent additive feedback systems by one constant change of residual coordinates.
use_when: Correlated noise permits linear mixing and a nonlinear, measure-preserving reparametrization must be excluded.
kind: rigidity
field: Causal inference
status: proved
checked: CHECKED by Codex · checked the common-form reduction, independent accumulation columns and integrating factor
source: https://hexagonmath.org/2612.09596v1 · §§2–3, residual equivalence, column averages, decay and derivative oscillations
found: 2026-12-29
---

## Statement

PROVED. For a finite nonempty labeled system on \(\mathbb R^n\) let
\(y_v(x)=x_v-b_v-\sum_{u\ne v}g_{vu}(x_u)\), with real \(C^1\) functions vanishing at zero, bounded derivatives and \(\inf_x|\det Dy(x)|>0\). Let \(y(X)\sim N(0,\Omega)\), \(\Omega\succ0\). For two such systems the laws of \(X\) coincide iff a unique constant invertible \(Q\) satisfies \(\tilde y=Qy,\ \tilde\Omega=Q\Omega Q^T\).

## Why it works

CHECKED. Each derivative column depends on just its coordinate. Independent column averaging preserves the determinant sign and lower bound by multilinearity, so even secant matrices have bounded inverses. The residual map is onto by openness and completeness. Put \(K=\Omega^{-1}\) and choose a common subsequence of slopes at positive infinity giving invertible column limits \(A,\tilde A\). The density identity bounds the difference of squared residual norms. Mixed differences with one coordinate sent to infinity identify all off-diagonal pairings. Scaling twice gives \(M=A^TKA=\tilde A^T\tilde K\tilde A\). Thus \(w=A^TKy\) and its counterpart differ by a diagonal vector \(\rho_i(x_i)\).

PROVED. With \(H=M^{-1}\), the log determinant ratio is \(\rho^THw+\rho^TH\rho/2\). Mixed differences bound the cross contributions in each nonconstant row by a constant times \(1+|\rho_j|\). The own-coordinate midpoint has slope bounded below by Cramer's rule, giving \(\rho_i(t)=O(1/|t|)\). At infinity the products of each residual difference and its own linear-growth term have upper and lower limit sequences with derivative tending to zero (penalize by a translated square). The determinant identity forces both sums of extreme limits to vanish, hence componentwise limits.

CHECKED. The column identity now holds for independent limiting columns. Average all but one in their closed convex hulls to obtain the corresponding columns of \(M\). The remaining derivative discrepancy times a positive principal minor vanishes. Freeze other coordinates at infinity along sequences with a positive cofactor. The remaining scalar equation is \(r'=p(c+rG)\), \(p>0\), \(G\) of the sign of \(t\) at both tails. Multiplying by \(\exp(-\int_0^t pG)\) gives a monotone function with both limits zero.

## Limits

The uniform determinant bound and full Gaussian density matter. The argument does not identify individual arrows without further restrictions. I did not check the weaker two-variable assumptions or all trial-only results.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED · No direct use. Gauge fixing does not give independent additive Jacobian columns with determinants uniformly separated from zero.
