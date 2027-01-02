---
name: Local log-concavity from a two-point variance bound
does: Use mixed derivative control and domination of the law along random segments to absorb the variance in a log integral.
use_when: A positive homogeneous weight may vanish, while spatial and parameter curvatures are coupled.
kind: concentration
field: Convex geometry
status: proved
checked: CHECKED by hand the integrated derivative estimate, interpolation density and factor one half. No audit of the range theorem.
source: https://hexagonmath.org/2612.09466v1 Thm 9, (16)–(20), pp. 12–13
found: 2026-12-29
---

## Statement

PROVED in Thm 9, isolating the smooth step. On a convex compact box \(Q\subset\mathbb R^d\) of positive volume and diameter \(\delta\), let \(f(x,t)\) be \(C^2\) on the box times a compact interval, \(f_{tt}\le0\), \(|\nabla_x f|\le C\), and in every unit spatial direction \(s\) assume
\[
 f_{ss}\le C^2,\qquad f_{st}^2\le(C^2-f_{ss})(-f_{tt}).
\]
For fixed integrable \(w\ge0\) of positive mass and \(q>0\), let \(\nu_t\) have density proportional to \(w e^{qf}\). For independent \(X,Y\sim\nu_t\) assume \((1-u)X+uY\) has law bounded by \(K\nu_t\) for every \(u\in[0,1]\). Then with \(\epsilon=K\delta(2C+C^2\delta)/2\),
\[
 \operatorname{Var}_{\nu_t}(f_t)\le\epsilon E_{\nu_t}(-f_{tt}),\qquad
 (\log\int_Q we^{qf})''\le-q(1-q\epsilon)E_{\nu_t}(-f_{tt}).
\]

## Why it works

CHECKED. On a segment of length \(l\) Cauchy–Schwarz bounds the squared endpoint difference of \(f_t\) by \((C^2l+2C)\int_0^l -f_{tt}\,ds\), since the two endpoint derivatives cost at most \(2C\). Average and divide by two. Differentiate the log integral. On a fixed orthant with \(w(x)=|D(1,x)|^\alpha\) for diagonal \(D\ne0,\alpha>0\), fixing the second endpoint for \(u\le1/2\) costs \(2^d\) in Jacobian, \(2^\alpha\) in weight and \(e^{qC\delta}\) in the exponential. Exchange endpoints for larger \(u\). PROVED in the paper, replacing a maximum by a power norm supplies the derivative inequality via covariance.

## Limits

Concavity needs qε at most one. Uniformity may fail when dimension grows. A sum of log-concave pieces need not be log-concave. The between-box variance still has to be paid.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED, untested. On a fixed-dimensional SU(2) holonomy block, take t to be a boundary interpolation and bound the conditional response variance before summing sectors. Kill the direct version if a nonzero mixed derivative survives where time curvature vanishes, or if the number of variables grows like the cutoff volume. A separate commutator estimate and control across boxes are needed for S1a.
