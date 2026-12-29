---
name: Finite prefix tests for all decreasing convex path costs
does: Certifies a whole family of weighted integral comparisons by rational evaluations of truncated quadratic integrals.
use_when: The paths cross repeatedly and both the convex cost and the decreasing weight can vary.
kind: comparison
field: Heat flow and convex order
status: proved
checked: Codex checked the analytic reduction and the breakpoint rule by hand. The reported 155 path comparisons were not replayed.
source: https://doi.org/10.5281/zenodo.25648574 English v1.12 Appendix C, pp. 51–52
found: 2026-12-26
---

## Statement

**PROVED** for a torus trajectory. **CHECKED** in this generality. For measurable \(X,X_0:[0,1]\to\mathbb R\), write \(d(x)=\operatorname{dist}(x,\mathbb Z)\), \(s=d(X)^2,\ s_0=d(X_0)^2\). Suppose for every \(0\le c\le1/4,\ 0\le u\le1\),
\[
 H_u(c)=\int_0^u[(c-s)_+-(c-s_0)_+]\,dq\ge0 .
\]
Then \(\int_0^1 w(q)(F(s)-F(s_0))\,dq\ge0\) for every nonnegative integrable decreasing weight and continuous decreasing convex \(F\) on \([0,1/4]\). For rational finite piecewise affine paths, jumps allowed, the hypothesis has a finite exact test.

## Why it works

**CHECKED.** Polygonal convex approximations are constants plus positive mixtures of the hinges, including \(c=1/4\) for the linear term. A decreasing weight is built from prefix indicators. Approximate then pass to the limit. Split paths at jumps, integer and half-integer crossings, segment endpoints and crossings of \(d(X),d(X_0)\). On each piece the integrand has fixed weak sign for every \(c\), so only split points need be used as \(u\). For fixed \(u\), the derivative in \(c\) off breakpoints is the difference of lengths where \(d(X),d(X_0)<\sqrt c\). These lengths are affine in \(\sqrt c\) between endpoint distance values. Test endpoints, including plateaus, and isolated interior derivative zeros. All candidate square roots and the integrated values are rational.

**PROVED · application.** The circle heat kernel of [heat-boundary](heat-boundary.md) is decreasing convex in squared distance. Jacobi's factors are positive affine functions with positive slopes in \(\cos^2(\pi d)\), itself decreasing convex in \(d^2\) by \(\sin y-y\cos y\ge0\) on \([0,\pi]\). Products preserve this cone of nonnegative functions. Take \(w=K_b(q/2)\) and the first factor as cost. **CITED** 155 rational comparisons for one recorded path against \(X_0=3q/2\).

## Limits

One global distribution comparison loses the ordering in the parameter. Failing a hinge rules out the entire cone claim, while a specific heat kernel may still pass. An exact polygonal certificate does not quantify errors in the observed path.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26), open as a comparison test.** On a proposed radial reduction, check decreasing convex dependence on squared class distance and a nonnegative decreasing second weight first. An oscillating character or negative prefix kills the cone argument. No control of nonabelian interactions follows from the abelian example.
