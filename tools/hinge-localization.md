---
name: Local recovery from hinge gaps
does: Control labeled variation on a likelihood interval from endpoint errors and area under a testing gap.
use_when: A simultaneous least favorable law supports all threshold tests and its competitor may have very large likelihood ratios.
kind: comparison
field: Statistical decision theory
status: proved
checked: CHECKED by Codex by integrating the clipped remainder and checking both endpoint conventions
source: https://hexagonmath.org/2612.09477v1 Proposition 3, Lemmas 4–5 pp. 3–4, Proposition 9 p. 8
found: 2026-12-29
---

## Statement

PROVED. On a finite set let q be a strictly positive probability, and r,s probabilities. Put \(U=r/q,V=s/q\), \(g(t)=E_q[(V-t)_+-(U-t)_+]\). Require \(\sum_{i\in E}(s_i-r_i)\ge0\) for both \(E=\{U>t\},\{U\ge t\}\) at every \(t\ge0\). This holds if r minimizes every \(H_t(z)=\sum(z_i-tq_i)_+\) over a convex family containing r,s. For \(0\le a\le b,\ G\subseteq\{a\le U\le b\}\),
\[
 \tfrac12\sum_G|s_i-r_i|\le
 \tfrac{g(a)+g(b)}2+\sqrt{\tfrac{q(G)}2\int_a^b g(t)\,dt}.
\]
If \(D(r\Vert q)\le B\), the same variation on \(\{U\ge T\}\), \(T>e\), is at most \(B/(\log T-1)+g(T)/2\).

## Why it works

For the convex-family implication test \((1-\lambda)r+\lambda s\) at \((1-\lambda)t\) against r at that same threshold. For small positive \(\lambda\) the active terms include ties and exclude all lower ratios. Move t just above a tied level for the strict version. Subtract the hinge supporting line with slope \({\bf1}_E\) at U. The nonnegative remainder has mean at most g. At a take the inclusive slope and at b the strict one to charge V outside the interval. Inside, integrating over t captures a triangle of area at least \((U-\mathrm{clip}_{[a,b]}V)^2/2\). Apply Cauchy–Schwarz. For the tail use \(u\log u-u+1\ge0\) and \(s(E)-r(E)\le g(T)\).

## Limits

Equal risk profiles alone allow relabeling. A normalized Bayes gap controls \(g(t)/(1+t)\), losing a factor at large t. The paper uses geometric shells and overlapping triangular examples for sharp asymptotics. I did not verify all asymptotic remainders.

## Tried on

- Yang–Mills (2026-12-29) — CHECKED. The uniform-bound shortcut failed. For the ground-state Markov kernel compare stationary endpoints to independent ones. Integrating the unnormalized excess hinge curve gives half the excited trace at double time. A rare persistent state keeps the area positive even as the maximum height tends to zero. See coverage.md for a two-state example and swap-threshold.md for a different experiment.
