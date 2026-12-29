---
name: Rigidity from a bounded subsequence of a volume rate
does: Use exact shear dissipation and one scalar subsequence to force equality throughout an expanding solution.
use_when: A shape variable lies on a noncompact matrix cone and the observed rate contains only the volume scale.
kind: rigidity
field: Mathematical relativity
status: proved
checked: CHECKED by Codex for the matrix cancellation, geodesic convexity, compactness and proper-time limit.
source: https://doi.org/10.5281/zenodo.25645013 §§1–3, pp. 1–4, Lemma 1 and Theorem 1.
found: 2026-12-28
---

## Statement

**PROVED.** Consider a spatially homogeneous massless Einstein–Vlasov solution of Bianchi type I on a marked flat three-torus or locally on \(\mathbb R^3\), proper-time metric \(-dt^2+h_{ij}(t)dx^idx^j\), \(\kappa>0\) and finite constant \(\Lambda\). Use a fixed nonnegative covariant momentum measure \(\mu\) with \(0<\int|p|\,d\mu<\infty,\ \int p\,d\mu=0,\ \int|v\cdot p|\,d\mu>0\) for all nonzero \(v\). Put
\[
 a=(\det h)^{1/6},\quad \gamma=a^{-2}h,\quad H=\dot a/a,\quad
 \Sigma=h^{-1}\dot h/2-HI,\quad U=\int \sqrt{p^\top\gamma^{-1}p}\,d\mu,\quad
 L=\int\frac{\gamma^{-1}pp^\top}{\sqrt{p^\top\gamma^{-1}p}}\,d\mu,
\]
using zero at the origin. Assume \(H>0\) on a branch reaching \(a=0\) at \(t=0\). On determinant-one positive definite shapes \(U\) has a unique minimum at \(\gamma_*\). If \(a/\sqrt t\) is bounded along any sequence \(t\downarrow0\), then on the whole branch
\[
 \gamma=\gamma_*,\quad\Sigma=0,\quad L=UI/3,\qquad
 \lim_{t\downarrow0}a/\sqrt t=(4\kappa U(\gamma_*)/3)^{1/4}.
\]
Otherwise the ratio tends to infinity.

## Why it works

**CHECKED from the reduced equations.** In \(\alpha=\log a,\ Q=a^2\Sigma,\ F=a^4H^2\) they read
\[
 \gamma'=2\gamma Q/\sqrt F,\quad Q'=-Q+\kappa(L-UI/3)/\sqrt F,\quad
 E=3F-\Lambda a^4=\kappa U+\tfrac12\operatorname{tr}Q^2 .
\]
Differentiation gives \(U'=-\operatorname{tr}(QL)/\sqrt F\), so \(E'=-\operatorname{tr}Q^2\). The trace is nonnegative by self-adjointness relative to \(\gamma\). Commutation of matrices at different times is unnecessary.

The strictly positive minimum of \(\int|v\cdot p|d\mu\) over unit \(v\) bounds \(U\) below by that constant times \(\sqrt{\lambda_{\max}(\gamma^{-1})}\). Fixed determinant makes sublevels compact. Along \(\gamma_0^{1/2}e^{sA}\gamma_0^{1/2}\) with \(A\) symmetric traceless, the integrand is \(\sqrt S,\ S=\sum y_i^2 e^{-s\lambda_i}\), in an eigenbasis of \(A\) for \(y=\gamma_0^{-1/2}p\). Its second derivative is \(\sqrt S(2\langle\lambda^2\rangle-\langle\lambda\rangle^2)/4\) with weights the summands divided by \(S\). Integration gives strict convexity for \(A\ne0\) by full span. Stationarity gives \(L=UI/3\).

If the past energy is infinite, \(t(a)=\int_0^a s\,ds/\sqrt{F(s)}=o(a^2)\). Otherwise \(F\) is bounded above and away from zero near the past end, \(\gamma,Q\) stay compact and the past dissipation integral is finite. Translate the equations to times tending to \(-\infty\). Bounded derivatives give a subsequential limit on each compact interval. The cosmological term and dissipation vanish there. Thus the limit has \(Q=0\) and is stationary at \(\gamma_*\). The past energy equals its absolute minimum. Monotonicity forces equality everywhere, and the time integral gives the constant.

## Limits

The reduced Einstein equations are inputs to this check. The argument fixes stress, not higher momentum moments. Mass, spatial curvature and lack of full span can destroy the identity or compactness.

## Tried on

- Yang–Mills (2026-12-28), ARGUED, no immediate use. A monotone scale functional with compact sublevels would be needed, with its only zero-dissipation trajectory at the desired extremum. Test whether a massless Gaussian fixed point also has zero dissipation before using a bounded subsequence.
