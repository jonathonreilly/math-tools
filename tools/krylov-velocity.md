---
name: Krylov speed from equilibrium density
does: Read the limiting distribution of polynomial depth from the spectral measure and the capacity equilibrium law of its bands.
use_when: Several spectral bands make individual recurrence coefficients oscillate indefinitely.
kind: decay-and-gaps
field: Spectral theory
status: proved
checked: CHECKED the one-band normalization and support comparison by hand.
source: https://arxiv.org/pdf/2612.37196v1 §II, Props. 1 and 2(a,b), pp. 5–8 and Apps. A–B
found: 2026-12-28
---

## Statement

PROVED. Let $E$ be a finite union of disjoint nondegenerate compact real intervals and $\omega(x)dx$ its logarithmic equilibrium probability (minimizer of the double integral of $\log(1/|x-y|)$). Let $\mu=w\,dx+\mu_{\rm pp}$ be a probability supported on $E$ together with isolated atoms $x_j$ outside $E$. Allow atoms at endpoints but none inside the bands. Assume $\sum_j\sqrt{\mathrm{dist}(x_j,E)}<\infty$, $\int_E\log w\,\omega\,dx>-\infty$, and $w$ locally bounded in the band interiors off a finite set.

For orthonormal polynomials $p_n$ of $\mu$, put $\varphi_n(t)=\int p_n(x)e^{-itx}d\mu$, $K=\sum n|\varphi_n|^2$. As $t\to+\infty$, depth $n/t$ under weights $|\varphi_n|^2$ converges in law to $v_\#(w\,dx)+\mu_{\rm pp}(\mathbb R)\delta_0$ with $v=1/(\pi\omega)$ inside bands, and $K/t\to\int_E v w\,dx$. Enlarging $E$ by an interval of new support strictly increases $v$ inside the old bands.

For probability reweighting $d\tilde\mu=\rho\,d\mu$, $|\rho-1|\le\delta<1$, one has $|\tilde K-K|\le\delta K$ at every time.

## Why it works

PROVED. Use the Christoffel–Darboux projection through depth $\ell$ and CITED finite-gap Szegő asymptotics. Smooth the oscillatory amplitudes on compact subintervals away from singularities and threshold speeds. The diagonal principal value detects the sign change at $t=\pi\ell\omega(x)$. Normalize the integrated pass band using finite propagation at large $\ell/t$. The same tail bound gives convergence of the first moment.

CHECKED. For $[-2,2]$, $\omega=1/(\pi\sqrt{4-x^2})$, hence $v=\sqrt{4-x^2}$, matching $x=2\cos k$. Enlarging the conductor lowers its exterior Green function. The positive difference vanishes on old bands with strictly positive inward derivative from above, reducing their equilibrium density. Reweighting compares every squared polynomial approximation error to $e^{-itx}$ multiplicatively. Minimize at each degree and sum the tail probabilities.

## Limits

A new band is not a bounded relative reweighting. The finite-band theorem does not justify replacing finite atomic spectra by interval hulls. I did not reproduce the full asymptotic or infinite-ladder estimates.

## Tried on

- Yang–Mills mass gap (2026-12-28) — ARGUED. Failed as a gap diagnostic. Translating every energy multiplies time amplitudes by a common phase, leaving depths unchanged. A vacuum reference and control of all states would still be needed.
