---
name: Removing a carrier by tangential integration
does: Bound parameter derivatives on a short scale independent of a distant oscillatory phase.
use_when: A radial cutoff translates and the phase minus one constant is a smooth multiple of an angular derivative.
kind: bound
field: Fourier analysis
status: proved
checked: Reader checked the transport identity, both critical-point regimes and Taylor averaging. Full maximal bound not checked.
source: https://arxiv.org/pdf/2612.40130v1 §3.1, Lemma 3.1 and Corollary 3.2, pp. 10–12
found: 2026-12-26
---

## Statement

PROVED for circle caps. CHECKED general form. Let R,q≥1, a smooth compactly supported window, A smooth compactly supported in (1/4,4)×(−1,1), with mixed derivatives of order j bounded by \(C_j M q^j\). For a smooth real phase φ suppose \(\phi-\rho=b\phi'\) for a real constant ρ and b smooth with bounded derivatives uniformly in the phase family. Define
\[
 S(t)=\iint a(R(t-r))e^{ir\phi(u)}A(r,u)\,dr\,du .
\]
Then \(\|\partial_t^n(e^{-i\rho t}S)\|_\infty\lesssim_n M q^n/R\) with constants depending on the indicated bounds and ‖a‖₁. For two such integrals with common q,R, ℓ=R^ε q, ε>0, and any N>0,
\[
 |S_1 S_2|(t_0)\lesssim_{N,\varepsilon}\ell\!\int_{|t-t_0|\le1/\ell}|S_1 S_2|(t)\,dt+R^{-N} M_1 M_2 .
\]

## Why it works

CHECKED. Move ∂t to r, then integrate the residual phase derivative in u. Each application of ∂t−iρ replaces A by \(\partial_r A-r^{-1}\partial_u(bA)\). Iterate and use the window mass. For \(\phi=\pm D\cos(\delta(u-u_*))\), 0<δ≤1/5, δ|u_*|≤π/2, use the critical value at |u_*|≤2. Then \(b=\tan(\delta(u-u_*)/2)/\delta\). Otherwise take ρ=φ(0). For D>0 the derivative divided by Dδ²|u_*| is bounded away from zero with all derivatives bounded, so its integral from 0 to u divided by itself works. For D=0 set b=0. Demodulate the product by the sum of carriers and take the Taylor polynomial through degree n−1 with n>N/ε. The error is \(O((q/\ell)^n M_1M_2)\). Evaluation at zero on fixed-degree polynomials is controlled by the L¹ norm on [−1,1].

## Limits

Two stationary points at different heights on one patch forbid a single smooth b. Constants deteriorate as ε shrinks. Only moduli survive the change of carrier.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no immediate use. Estimating a real exponential of the Wilson action by discarding a carrier would change its modulus.
- Bochner–Riesz maximal estimates in higher dimension (2026-12-26) — ARGUED, untested. First check whether a uniformly smooth angular vector field removes the residual phase on each rescaled patch.
