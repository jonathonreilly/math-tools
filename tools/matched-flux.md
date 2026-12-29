---
name: Trace cancellation at matched conformal cutoffs
does: Make a difference of volume fluxes finite and remove the connection correction with one leading-trace test.
use_when: Two asymptotically Einstein fillings share boundary data but individual bulk terms diverge.
kind: comparison
field: Geometric analysis
status: proved
checked: CHECKED by Codex the determinant order, radial connection traces and vector replacement.
source: https://arxiv.org/abs/2612.39912 pp. 1–3 equations 3–18 and 24–25
found: 2026-12-26
---

## Statement

PROVED. Consider two vacuum Einstein metrics in dimension \(n+1,\ n\ge2\), common \(\Lambda<0\), with common Fefferman–Graham collar \(g=\ell^2x^{-2}(dx^2+\gamma)\) and barred counterpart, \(\ell^2=-n(n-1)/(2\Lambda)\). Match the boundary metric \(\gamma_0\), polyhomogeneous Killing fields \(X,\bar X\) at the boundary, and spacelike hypersurfaces near their smooth compact outer cut, with compact truncations. Assume the cited expansions with differentiated remainders,
\(\gamma-\bar\gamma=x^nh+O(x^{n+\alpha}),\ \mathrm{tr}_{\gamma_0}h=0,\ 0<\alpha<1\), and the usual common lower terms, including any order-\(n\) logarithm. With future normal and outward boundary orientations let \(K_g(C,X)=-(16\pi)^{-1}\int_C\nabla^{[\mu}X^{\nu]}d\sigma_{\mu\nu}\), brackets with factor \(1/2\), \(d\sigma_{\mu\nu}=\iota_{\partial_\nu}\iota_{\partial_\mu}\epsilon_g\). For compact smooth inner cuts \(S_a\) and no reference inner cut,
\[
 H_{\rm rel}=-\sum_a K_g(S_a,X)-\frac{\Lambda}{4\pi(n-1)}
 \lim_{\epsilon\downarrow0}\left(\int_{S_\epsilon}\iota_X\epsilon_g-
 \int_{\bar S_\epsilon}\iota_{\bar X}\epsilon_{\bar g}\right).
\]
Here the truncations use the same \(x\ge\epsilon\) and \(H_{\rm rel}\) is the limiting outer Komar difference in the cited Hamiltonian convention.

## Why it works

CHECKED. The first variation of the tangential volume is half the trace, leaving \(O(x^{n+\alpha})\), hence \(O(x^{-1+\alpha})\) bulk difference. The radial Killing equations give equal normal components and tangential difference \(O(x^{n+2})\). Also \(\Delta\Gamma^x_{AB}=(1-n/2)x^{n-1}h_{AB}+O(x^{n-1+\alpha})\). Its leading trace and that of \(\Delta\Gamma^\rho_{x\rho}\) vanish. Multiplying the traced difference by inverse metric and volume density gives \(O(x^\alpha)\) normally and \(O(x)\) tangentially. Replacing the reference generator costs \(O(x^2)\) in Komar density. Subtract Stokes identities before taking the limit.

## Limits

A trace mismatch permits a logarithmic bulk divergence. Reference inner cuts add their own Komar terms with opposite sign. I did not independently verify the external Hamiltonian identification or thermodynamic extensions.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED · Untested analogy for matching local counterterms on two tori. The extensive vacuum term already cancels in the Wilson difference. Any surviving order-one winding contribution defeats this route to smallness.
