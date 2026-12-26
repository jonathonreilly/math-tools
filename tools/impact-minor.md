---
name: Impact-parameter veto by a helicity minor
does: Excludes a positive heavy-state completion when a helicity-changing Fourier kernel dominates its diagonal near zero.
use_when: Contact terms and remote spectral weight are proposed to repair a linear high-energy term.
kind: counterexample
field: Scattering amplitudes
status: conditional
checked: Codex · Checked the punctured-plane positivity obstruction. The heavy-state limit, helicity calculation and numerical bootstrap were not certified.
source: https://arxiv.org/abs/2612.39789 pp. 2–3 equations (4)–(7) and text below (7), companion cited as reference 22
found: 2026-12-26
---

## Statement

**ARGUED** heavy-state hypothesis of the source. Suppose a matrix coefficient $F(-|q|^2)$ (with angular factors understood) of linear high-energy growth must be representable as $\int e^{iq\cdot b}\,dW(b)$ in two transverse dimensions, with $W$ a positive semidefinite matrix measure. On $0<r=|b|<r_0$ suppose a principal two-by-two block of its inverse Fourier density has diagonals $aK_0(mr),dK_0(mr)$ with $a,d\ge0$, $m>0$, and off-diagonal $ce^{4i\theta}K_4(mr)$ and its conjugate. Here $K_j$ are modified Bessel functions of the second kind. Then $c=0$, even allowing arbitrary terms supported at $b=0$.

## Why it works

**CHECKED.** Positivity on annuli requires $|c|^2 K_4^2\le ad K_0^2$. **CITED** small-argument asymptotics $K_4(z)\sim48z^{-4}$ and $K_0(z)\sim\log(1/z)$ contradict this for $c\ne0$. Fourier polynomials give distributions at the origin only. The same argument applies with any nonzero positive integer Bessel order replacing four if the leading coefficient survives.

## Limits

This conditional test is independent of the paper's numerical coupling bounds. A limit of heavy residues must justify the positive representation. Finite mass exchanges can change the punctured density. The letter uses spectral gaps as inputs and refers details to a companion work.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, no direct use.** A gapped meson scattering ansatz would assume spectral information unavailable here. For a candidate transfer kernel first verify matrix positivity after the transform, since scalar positivity at zero momentum is insufficient.
- Large-$N$ QCD bootstrap — **ARGUED, open.** Apply the principal-minor test to proposed truncations before optimizing the finite-mass spectrum. A failed minor excludes that completion mechanism alone.
