---
name: Transverse maximization for a stress potential
does: Convert a directional curvature estimate valid only at low energy into an upper chord bound on every causal line.
use_when: A potential has nonnegative spatial curvature and the evolution law is useful only near a vacuum.
kind: bound
field: Nonlinear wave equations
status: proved
checked: Codex checked the spatial mass estimate, finite speed transfer, convexity argument and exponents by hand. The full Fourier commutator proof was not independently verified.
source: https://doi.org/10.5281/zenodo.25653650 (pp. 4–6, §3.2 and Lemma 3, equations (8)–(15))
found: 2026-12-26
---

## Statement

PROVED mechanism in the following sufficient form. Let \(F\) on the space-time plane be Lipschitz with both partial derivatives bounded by \(M\). Let \(F_{xx}=e\) be nonnegative, with locally integrable spatial densities continuous in time in \(L^1\), satisfying
\[
 E_R(s)\le E_{R+|s-q|}(q),\qquad E_R(s)=\int_{|y-x|\le R} e(s,y)\,dy
\]
at every center \(x\). Smooth \(F\) by any nonnegative smooth probability kernel supported in \((-S,S)^2\) to get \(F_S\). Fix \(S\ge1,\delta>0,|b|\le1\). Suppose
\[
 (\partial_t+b\partial_x)^2F_S(t,x)\ge-\Lambda
 \quad\text{whenever}\quad
 \sup_{|s-t|\le3S}E_{8S}(s)\le64\delta S,
 \qquad \Lambda\ge0.
\]
Then on any line \(z(t)=x_0+bt\), \(F(t,z(t))\) exceeds its endpoint interpolant on a length \(T\) interval by at most
\[
 4MS+M^2/(2\delta)+\Lambda T^2/8.
\]

## Why it works

CHECKED. Maximize \(F_S(t,z(t)+r)-\delta r^2/2\) in \(r\), obtaining \(A(t)\) at a point \(x=z(t)+r\). The gain lies between zero and \(M^2/(2\delta)\). Test the same maximum at \(r\pm32S\). The second spatial difference equals the integral of \((32S-|y-x|)_+\) against \(e_S\) and is at most \(\delta(32S)^2\). On radius \(16S\) this bounds smoothed mass by \(64\delta S\). Some time within \(S\) has unsmoothed mass at most this on radius \(15S\), by positivity of the convolution. The propagation inequality gives the hypothesis throughout the required cylinder.

At neighboring times keep that maximizing offset fixed as a lower test. The lower symmetric second derivative of \(A\) is at least \(-\Lambda\). Adding \((\Lambda+\epsilon)t^2/2\) rules out an interior positive maximum above any chord. Send \(\epsilon\) to zero and use \(|F_S-F|\le2MS\) twice.

## Limits

PROVED application. For a small energy perturbation in \(H^1\times L^2\) of the static one-dimensional kink for \(U=(1-\phi^2)^2/2\), the elementary local estimate costs \(C\delta(S^{-2}+\sqrt{\delta S})\). Taking \(S=T^{1/6},\delta=T^{-5/6}\) costs \(O(T^{5/6})\). For its square-shaped smooth weight \(K_S=S^{-2}\psi(t/S,x/S)^2\) with integral one the paper improves the curvature loss to \(CS^{-4}\) at \(\delta=S^{-2}\), giving \(O(T^{2/3})\) with \(S=T^{1/3}\).

CHECKED mechanism for the improvement. Put \(\lambda=1-b^2\). Close to the mass shell \(\tau^2-k^2=4\) and to \(k=b\tau\), the rescaled frequency \(\sqrt\lambda\,\tau\) is near \(\pm2\). Three numbers of absolute values between \(7/4\) and \(9/4\) cannot sum to zero. The projected cubic integral vanishes. Leakage costs a transverse derivative divided by \(\sqrt\lambda\), absorbed using the cubic prefactor \(\lambda\) and the positive transverse square. At \(\lambda=0\) there is no cubic. Frequency exclusion alone gives no leakage estimate.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. A test for a proposed effective stress description would be to check that its renormalized one-dimensional marginal obeys the positive energy propagation inequality after vacuum subtraction. A negative smeared density breaks the tent step. No such input for the Wilson pressure is known here.
- Asymptotic stability of the \(\phi^4\) kink without symmetry (2026-12-26). PROVED partial use in the source. A sublinear chord cost constrains drift but does not alone prove decay of internal oscillations.
