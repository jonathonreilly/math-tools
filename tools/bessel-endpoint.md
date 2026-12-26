---
name: Finite-part projection of a singular Bessel mode
does: Evaluate a divergent overlap by a single endpoint subtraction and an opposite-end Wronskian.
use_when: An excluded zero mode lies outside the spectral Hilbert space but enters a projected Green function.
kind: computation-to-proof
field: Spectral theory in cosmology
status: proved
checked: Codex rederived the value and sign from the Bessel equation and both endpoint expansions.
source: https://arxiv.org/abs/2612.40178 §III and Appendix A pp. 17–19, (A2)–(A13) and (A26)–(A30)
found: 2026-12-26
---

## Statement

PROVED. For $\Re\mu>-1/2$, $\mu\ne3/2$, let $c=-\sqrt{2/\pi}\,2^{-\mu}/\Gamma(1+\mu)$. On the positive real axis,
\[
\lim_{\epsilon\downarrow0}\left(\int_\epsilon^\infty J_\mu(x)J_{-3/2}(x)\frac{dx}{x}
+\frac{c\,\epsilon^{\mu-3/2}}{\mu-3/2}\right)
=\frac{2\cos(\pi(\mu+1/2)/2)}{\pi(\mu^2-9/4)} .
\]
In particular this prescribes the imaginary-order overlap without integrating an oscillatory divergence. The prescription agrees with continuation from $\Re\mu>3/2$.

## Why it works

CHECKED independent route to the CITED Weber–Schafheitlin evaluation. Set $u=J_\mu,v=J_{-3/2}$. The Bessel equations give $(x(u'v-uv'))'=(\mu^2-9/4)uv/x$. At zero the primitive before division is $(\mu+3/2)c x^{\mu-3/2}+O(x^{\Re\mu+1/2})$. At infinity the two cosine asymptotics and their derivatives give $(2/\pi)\sin(\pi(\mu+3/2)/2)$. Divide and remove just the first endpoint term.

## Limits

At resonance a log subtraction needs a separate convention. Farther left more terms can survive. The identity does not control errors in the hybrid continuum quadrature or validate a choice of self-adjoint extension. I did not reproduce the observational forecasts.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct use. A Wilson torus has no such singular endpoint. A proposed subtraction in a spectral decomposition would have to cancel with exactly the same normalization on both tori.
