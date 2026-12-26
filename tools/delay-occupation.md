---
name: Derivative weights for alternating delay trees
does: Normalize a decreasing harmonic tree and compute the cost of visits to a bounded terminal band.
use_when: A signed two-type recursion has a continuous benchmark whose opposite derivatives have fixed signs.
kind: multiscale
field: Linear sieve
status: proved
checked: CHECKED by reader for the change of measure, invariant densities and regeneration bound on band visits. Dickman tail estimates, prime coupling and final numerical margin were not checked.
source: §4 delay equations https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-quadratic-bound-for-Jacobsthals-function-September-25-2026/paper.pdf | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-quadratic-bound-for-Jacobsthals-function-September-25-2026/build/sections/functions.tex#L11-L56 | §4 tilt and regeneration https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-quadratic-bound-for-Jacobsthals-function-September-25-2026/paper.pdf | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-quadratic-bound-for-Jacobsthals-function-September-25-2026/build/sections/functions.tex#L237-L442 | §4 invariant densities https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-quadratic-bound-for-Jacobsthals-function-September-25-2026/paper.pdf | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-quadratic-bound-for-Jacobsthals-function-September-25-2026/build/sections/functions.tex#L504-L553
found: 2026-12-26
---

## Statement

PROVED · Put \(A=2e^{\gamma}\) with Euler's constant \(\gamma\). Use \(f=0\) on \([0,2]\), \(F=A/s\) on \([1,3]\), then \((sf)'=F(s-1)\) above 2 and \((sF)'=f(s-1)\) above 3, with continuous matching. At even states \(s\ge2\) use \(\phi_e=s^2f'\) (right derivative at 2), and at odd states \(s\ge1\) use \(\phi_o=-s^2F'\). They are positive, tend to zero and satisfy
\[
 \phi_i(s)=\int_{m_i(s)}^\infty (t+1)t^{-2}\phi_{i'}(t)\,dt,\quad
 m_e=s-1,\quad m_o=\max(2,s-1),
\]
where \(i'\) is the other type. A node has gap \(r>0\), cutoff \(b=r/s\). Choose \(0<x\le b\) with measure \(dx/x\), also requiring \(r-x\ge2x\) at odd parents. Set \(t=r/x-1,\ r'=r-x,\ b'=x\) and switch type. Draw \(t\) instead from the displayed integrand divided by \(\phi_i(s)\). For each finite length the harmonic path measure equals this probability law times
\[
 (r_{\rm end}/r_{\rm start})^2\,\phi_{\rm start}(s_{\rm start})/\phi_{\rm end}(s_{\rm end}).
\]
The finite invariant densities are proportional, with the same constant, to \(\phi_e(s)\) and \((1-s^{-2})\phi_o(s)\).

## Why it works

CHECKED · Differentiating once more gives \(-\phi_i'(s)=s\phi_{i'}(s-1)/(s-1)^2\) on the active intervals. Integrate from infinity. Dividing \(dt/(1+t)\) by the new density gives exactly one factor of the endpoint ratio. For incoming even states integrate \(1-s^{-2}\) from 1 to \(t+1\) to get \(t^2/(t+1)\). For odd states integrate one from 2 to \(t+1\) to get \(t-1\). Multiplying by the density factor recovers each invariant density.

PROVED · Odd \(s\le3\) has one common outgoing law. At large \(s\), overshoot of \(s-1\) by at least \(h\) has probability \(\phi_i(s+h)/\phi_i(s)\), giving exponential drift back to a compact set by the paper's tail estimates. Returns have exponential moments. Each completed cycle consumes at least \(\log(4/3)\) of log gap. CHECKED · For a fixed log-gap interval only a bounded number of regeneration times fit. Count the cycle straddling its upper entrance separately (or restart at the first band visit with compact state). Subsequent complete cycles have bounded mean length, so bounded-state band occupation from a compact start has harmonic cost \(O(r_{\rm start}^{-2})\) for fixed positive gap endpoints.

## Limits

CHECKED · A direct bound on visits with \(s\le M\) needs no renewal theorem. Each such arrival consumes at least \(\log(1+1/M)\), so a log band of length \(L\) sees at most \(1+L/\log(1+1/M)\) of them. Unbounded arrival ratios can make \(1/\phi\) huge. The discrete prime process needs its own comparison. Positivity and vanishing at infinity are substantive inputs.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, untested. If a two-sided blocking comparison supplies differentiable upper and lower envelopes, check whether their signed derivatives satisfy the positive adjoint recursion without cutoff-dependent constants. A sign change or a nonzero term at infinity kills this normalization. No such Wilson recursion is supplied.
- Vaughan's near-linear Jacobsthal bound (2026-12-26) · ARGUED, open. Test whether modifying the admission rule leaves a positive derivative pair away from the critical ratio two.
