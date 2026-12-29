---
name: Comparing a restricted heat kernel by moving the diffusion time
does: Determines the sign of a torus heat integral relative to the closed-path value from its endpoint.
use_when: Two kernels run at different speeds on a line segment and the integrated Fourier series oscillates.
kind: comparison
field: Heat flow and vortex dynamics
status: proved
checked: Codex checked the change of variables, flux sign and slow mode by hand for the stated integral. No simulation or field-theory transfer checked.
source: https://doi.org/10.5281/zenodo.25648574 English v1.12 §7.8 (7.22), Appendix C, pp. 50–51
found: 2026-12-26
---

## Statement

**PROVED · reduced diffusion model.** For \(K_t(x)=\sum_{j\in\mathbb Z}e^{-tj^2}\cos(2\pi jx)\), \(\alpha^2,b>0,\ \xi\in\mathbb R\), put
\[
 w_\xi(b)=\int_0^1 K_{\alpha^2 b}(\xi q)K_b(q/2)\,dq .
\]
Then
\[
 \operatorname{sgn}\big[w_\xi(b)-K_{(\alpha^2+4\xi^2)b}(0)\big]
 =\operatorname{sgn}\sin(2\pi|\xi|).
\]
For every integer \(n\ge0\), \(\inf_{b>0}w_\xi=1\) if \(n\le|\xi|\le n+1/2\), whereas the infimum is below one for \(n+1/2<|\xi|<n+1\).

## Why it works

**CHECKED.** Put \(\lambda=2|\xi|,\ \tau=\alpha^2 b+\lambda^2(b-s)\). Interpolate by
\[
 F(s)=\int_{-1/2}^{1/2} K_\tau(\lambda x)K_s(x)\,dx,\qquad 0<s\le b .
\]
At zero the second factor tends to the periodic point mass, giving the comparison term. At \(b\) evenness gives \(w_\xi\). Both kernels satisfy the heat equation with coefficient \(1/(4\pi^2)\). The first factor runs backward with the correct spatial multiplier. Two integrations by parts cancel the bulk, and \(K_s'(\pm1/2)=0\), giving
\[
 F'(s)=-\frac{\lambda}{2\pi^2}K_\tau'(|\xi|)K_s(1/2).
\]
**CITED** Jacobi's triple product. Its \(x\)-dependent factors are \(1+2r^{2m-1}\cos(2\pi x)+r^{4m-2}\) with \(r=e^{-t},m\ge1\). Log differentiation gives strict sign opposite to the sine except at its zeros. In the negative bands the leading correction to one as \(b\to\infty\) is \(2e^{-\alpha^2 b}\sin(2\pi|\xi|)/(2\pi|\xi|)\), since all pure nonconstant modes of the second factor integrate to zero. This last check is needed to cross one.

## Limits

This proves a kernel comparison. Mapping vortex trajectories to the kernel is an additional physical assumption. The proof of a pathwise sign does not certify the timing of pair creation or a typical trajectory. A variable slope produces interior derivative terms.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26), no direct gap use.** Moving a heat parameter across a proposed seam would require matching generators. Differentiate once on a single plaquette. Any uncancelled drift or sign-indefinite boundary term obstructs this proof. The identity already works on a circle.
