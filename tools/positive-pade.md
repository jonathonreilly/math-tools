---
name: Positive exponential interpolation at coalescing nodes
does: Construct two low-degree polynomials positive on the whole interval matching exponential odds on a finite grid.
use_when: An exact positivity constraint survives between sample nodes and interpolation becomes singular as the scale vanishes.
kind: construction
field: Approximation and quantum equilibrium
status: proved
checked: CHECKED by Codex on the limiting kernel, real zero count and odd/even size thresholds. No global temperature range verified.
source: https://hexagonmath.org/2612.07497v1 — Hopping size theorem and high-temperature interpolation appendix · [TeX 03](../work/03.txt) lines 916, 82
found: 2026-12-27
---

## Statement

PROVED. Fix \(d\ge0\) and \(M\) distinct \(x_i\in[-1,1]\). If \(M\le2d+1\), for all sufficiently small real \(|a|\) there exist real polynomials \(P,Q\) of degree at most \(d\), strictly positive on the entire interval, satisfying \(P(x_i)=e^{-ax_i}Q(x_i)\). If \(M\ge2d+2\) and \(a\ne0\), even without positivity the only pair is zero.

## Why it works

Pad to \(2d+1\) distinct nodes and solve for \(e^z q(z)-p(z)\) vanishing at \(z_i=-ax_i\), \(q(0)=1\), replacing point equations by successive Newton divided differences. The limit at zero imposes Taylor equations through degree \(2d\). CHECKED. In the homogeneous problem the polynomial \(\sum_{l=1}^d q_l (j)_l\) in falling factorials vanishes for \(j=d+1,\ldots,2d\) after multiplying the high equations by \(j!\). Zero is one more root. Thus \(q=p=0\). Continuity gives a solution and \(P(x)=p(-ax),Q(x)=q(-ax)\) approach one uniformly. Conversely differentiate \(e^{ax}P-Q\) \(d+1\) times. The remaining polynomial factor \((\partial+a)^{d+1}P\) cannot vanish identically for \(P\ne0\). Apply Rolle.

For \(N\ge2\) cosine nodes from the \(N\)th roots of unity, \(M=\lfloor N/2\rfloor+1\). Combined with [graded flux](graded-flux.md) for occupation odds proportional to \(e^{-a\cos k}\), this gives minimal interval size \(\lfloor(N+2)/4\rfloor+1\) for sufficiently small nonzero \(|a|\). Evenize rates by reflection for necessity.

## Limits

Fixed grid. Neither a uniform positive radius as \(N\) grows nor a large-\(|a|\) construction follows.

## Tried on

- Yang–Mills (2026-12-27) · ARGUED. No direct use. Weak bare coupling corresponds to a growing Wilson exponent and an increasing resolution, outside the fixed-grid small-tilt guarantee.
