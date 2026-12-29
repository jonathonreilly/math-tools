---
name: Localizing a Fermi excess by square-root multipliers
does: Replace a signed spectral energy density by a positive density at a cost below surface order.
use_when: The kinetic symbol changes sign at a Fermi surface and localization must retain the boundary term.
kind: bound
field: Spectral geometry
status: proved
checked: CHECKED by Codex by expanding the double commutator and integrating the threshold layers
source: https://hexagonmath.org/2612.07153v1 §2, localization lemma and §4, limit measure
found: 2026-12-26
---

## Statement

PROVED. Let \(d\ge2,\ 0<\theta\le1,\ R\ge2\). For open \(\Omega\subset\mathbb R^d\) and \(0\le G\le D=1_\Omega\) assume an orthonormal expansion with occupations \(\nu_l\), orbitals \(u_l\in H^1_0(\Omega)\) extended by zero, and \(|\Omega|+\int(\rho+t)\le C_0 R^d\), where \(\rho=\sum\nu_l|u_l|^2,\ t=\sum\nu_l|\nabla u_l|^2\). Set \(e=-\Delta-\theta,\ g_\pm=\sqrt{e_\pm}\), and \(L=\int(\theta-|p|^2)_+ dp/(2\pi)^d\). Let \(\mathcal D\) denote the nonnegative diagonal density of \(g_+ G g_+ + g_-(D-G)g_-\). For fixed real \(f\in C_c^\infty(B_1)\) put \(F(x)=f(x/R)\). Then
\[
 \left|\int F\mathcal D-\int\big[F(t-\theta\rho+L D)+\tfrac12\nabla F\cdot\nabla\rho\big]\right|
 \le C_{d,C_0,f} R^{d-2}\log R .
\]

## Why it works

CHECKED. Use \(2gFg=Fg^2+g^2F-[[F,g],g]\). The first two terms give the local form by integration by parts. For either multiplier let \(A\) denote its positive input \(G\) or \(D-G\). At frequency shift \(q\) the error has squared symbol difference \(m_q(p)=|g(p+q)-g(p)|^2\). Cauchy bounds the trace integrand by \(|\widehat F(q)|(\operatorname{Tr}m_q A\operatorname{Tr}m_{-q} A)^{1/2}\).

For \(h=|q|\le1\) the Fourier diagonal of \(A\) is at most \(|\Omega|\). On \(|p|\le4\) the layer \(||p|^2-\theta|\le C h\) has volume \(O(h)\) uniformly by \(d\ge2\), and \(m_q=O(h)\). Dyadic outer layers of thickness comparable to \(s\ge Ch\) give \(O(h^2/s)\) over volume \(O(s)\). Outside \(|p|\le4\) the minus multiplier vanishes at both arguments, and the plus difference costs \(O(h^2)\) against \(\operatorname{Tr}G\). Larger shifts cost \(O(R^d(1+h^2))\) by translating the compact minus support and the energy bound. Scale the rapidly decaying Fourier transform to finish.

## Limits

ARGUED. The logarithm comes from the square-root edge. Constants depend on the smooth test family. One cannot replace it by arbitrary discontinuous shrinking cutoffs. I did not verify the subsequent cell optimization.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No immediate use. A surface-order remainder still exceeds an order-one torus budget, and the translation-invariant dispersion is missing for the interacting transfer.
