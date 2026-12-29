---
name: A variation bound for folded radial projections
does: Turn an angular Lipschitz bound into a projection-area inequality counting all layers.
use_when: A radial sheet fits inside a sphere but folds can give many points the same projection.
kind: bound
field: Geometric optics
status: proved
checked: CHECKED the endpoint budgets and the weighted layer argument by hand.
source: https://doi.org/10.5281/zenodo.25651741 supplement pp. 16–17, Lemma S4.5
found: 2026-12-26
---

## Statement

PROVED. Let \(\chi:[-\pi/2,\pi/2]\to[0,\pi/2)\) be 1-Lipschitz. Put \(R(h)=\cos h\cos\chi(h)\), \(N(x)=\#R^{-1}(x)\). For \(0\le a<1\),
\[
 \int_a^1 N(x)\,dx\le2(1-a).
\]
Consequently \(\int_0^1 wN\le2\int_0^1 w\) for nonnegative nondecreasing \(w\). For \(w(x)=x\) this bounds the projected radial area per azimuth by the unit sphere's even when the sheet has dents.

## Why it works

PROVED. Set \(A=h+\chi,\ B=h-\chi\). Both increase weakly and \(2R=\cos A+\cos B\). The area formula counts variation on components of \(R>a\). At endpoints the cosine sum is \(2a\). On a component \((l,r)\) with \(A(l)\ge0,\ B(r)\le0\), half the sum of the cosine variations equals \(\cos A(l)-\cos A(r)\). These differences telescope from above.

CHECKED. If \(A(l)<0\) replace the first term by one, and if \(B(r)>0\) replace the negative last term by \(1-2a\). These exceptions occur only at the extremes since a component has \(A(r)\ge0,\ B(l)\le0\). Both exceptions together cost \(2-2a\). Take finite subcollections then a limit, and layer the upper-interval indicators of \(w\).

## Limits

An enclosure in the sphere alone gives no tilt bound. The analytic proof is separate from the computer-assisted optical parameter ranges. No certification of those ranges here.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. No use seen. A many-body transfer spectrum has no such radial parametrization.
