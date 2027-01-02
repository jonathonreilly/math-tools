---
name: Adjoint test for energy across logarithmic scales
does: Converts an integrated radial flux error into a distribution of energy on logarithmic scales using endpoints only.
use_when: A small perturbation exponent multiplies an unbounded logarithmic scale interval.
kind: multiscale
field: Geometric analysis
status: proved
checked: Codex derived the endpoint error identity and checked both energy moments
source: https://arxiv.org/pdf/2612.37362 Theorem 5.10 pp. 35–38, (5.21)–(5.23)
found: 2026-12-29
---

## Statement

PROVED · analytic step. Let integer \(n\ge2,\ \beta=p-n\downarrow0,\ 0<a<b\le1\), with \(\beta\log(1/a)\) bounded. Endpoints and a nondecreasing absolutely continuous function \(0\le E\le C\) on \([a,b]\) can depend on \(\beta\). Assume
\[
\delta=\int_a^b |(p-1)r E'(r)-\beta E(r)|\,dr/r=o(1).
\]
Put \(s(r)=\beta\log(1/r)\). For continuous \(\phi\) on the fixed range (including zero), let
\(B(s)=(n-1)^{-1}\int_0^s e^{n(s-t)/(n-1)}\phi(t)\,dt\).
Then
\[
\int_a^b r^\beta\phi(s(r))\,dE(r)
=a^\beta B(s(a))E(a)-b^\beta B(s(b))E(b)+o(1).
\]

## Why it works

CHECKED. The derivative of \(r^\beta B E\) is \(r^\beta[B E'+(B-B')\beta E/r]\), with primes on \(B\) in scale time. Substituting the flux leaves \(-\phi+\beta(B-B')\) multiplying \(E'\) by \((n-1)B'-nB=\phi\). The absolute error is at most \(\|B-B'\|_\infty(\delta+\beta C)\).

PROVED. For the map problem (5.22) supplies the left-hand representation. Adjacent endpoints telescope after inserting body energies. A unit bubble at scale time \(\ell\) contributes \(\phi(\ell)+B(\ell)\). CHECKED. At \(\phi=1,e^s\) this gives \((n-1+e^{n\ell/(n-1)})/n\) and \(e^{n\ell/(n-1)}\), respectively.

## Limits

ARGUED. A pointwise small residual on an expanding interval is insufficient. Neither the flux estimate for maps, the substitution from gradient to radius nor the stronger image-diameter criterion was independently verified.

## Tried on

- ARGUED · Yang–Mills (2026-12-29), untested. Look for a closed evolution of a bulk-subtracted defect with a summable error. Kill the analogy if the residual per scale has constant size or if the homogeneous slope follows from dimensional scaling alone. The same formal manipulation then works for U(1).
