---
name: Lower oscillation from anisotropic area control
does: Force one coordinate to vary on every continuum and bound joint fiber cardinality.
use_when: A measure of dimension below two pushes forward below area under two coordinates of complementary regularity.
kind: rigidity
field: Analysis on metric spaces
status: proved
checked: CHECKED by Codex by an explicit scale choice and an endpoint counterexample
source: https://arxiv.org/pdf/2612.40563 Propositions 3.1–3.2, pp. 10–12
found: 2026-12-26
---

## Statement

PROVED locally on the carpet. CHECKED abstraction. Let $1<p<2$ and let a metric space carry a Borel measure $\mu$. Suppose on a region $U$ the continuous functions $f,g$ satisfy $|f(x)-f(y)|\le A d(x,y)$ and $|g(x)-g(y)|\le B d(x,y)^{p-1}$, and $(f,g)_*(\mu|_U)\le K\,dx\,dy$. Assume $\mu(B(x,r))\ge c r^p$ whenever $x\in U$, $0<r\le r_0$ and $B(x,r)\subset U$, with positive constants. Every joint fiber in the interior of $U$ has at most $4KAB/c$ points. For every compact connected $C\subset U$ with diameter $0<D\le r_0$ and $B(x,D)\subset U$ for all $x\in C$,
$$\operatorname{osc}_C f\ge \frac{c}{18KB}\delta^{p-1} D,\qquad
\delta=\min\{1/4,(c/(36KAB))^{1/(2-p)}\}.$$

## Why it works

CHECKED. Balls of radius $r$ at finitely many distinct fiber points are disjoint for small $r$ and their images lie in a rectangle of area at most $4ABr^p$. For the continuum, distance from a diameter endpoint assumes every value in $[0,D]$. Take points at spacing $3r$ in that coordinate, $r=\delta D$. The union of the balls has mass at least $cDr^{p-1}/3$ and at most $3KB D^{p-1}(\operatorname{osc}_C f+2Ar)$. The choice of $\delta$ absorbs the last term.

## Limits

CHECKED. At $p=2$ ordinary planar coordinates satisfy the measure and regularity bounds and the first coordinate is constant on a vertical segment. I did not verify the source's construction of the area inequality.

## Tried on

- Yang–Mills (2026-12-26) ARGUED · No use seen. A possible target is nonattainment of conformal dimension on other self-similar carpets with a flux coordinate.
