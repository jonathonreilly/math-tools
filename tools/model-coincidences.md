---
name: Summing exact rational coincidences through bias and width
does: Bound weighted modeled collisions linearly by first mass using soft gcd cutoffs and drift of actual centers.
use_when: Rational surrogate points can coincide exactly while the true interval centers have width-dependent shifts.
kind: bound
field: Metric Diophantine approximation
status: proved
checked: CHECKED by reader for the two height regimes, orientation and dyadic sum. Mask construction and recognition of a shared model are not checked.
source: §7 exact equality bound https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-weak-inhomogeneous-Duffin-Schaeffer-conjecture-September-25-2026/paper.pdf | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-weak-inhomogeneous-Duffin-Schaeffer-conjecture-September-25-2026/build/sections/direct.tex#L383-L532
found: 2026-12-26
---

## Statement

PROVED · The following is the common-model counting step, with a fixed mask and tier. Let \(q\ge1,\ (a,q)=1,\ \Delta\in\mathbb R,\ 0<h<.01\). Take finitely many rows, one for each distinct positive integer \(V\) used, with half-scale \(\rho_V>0\), \(H_V=2+q+|\Delta|/(V\rho_V)\). Within each row, points with distinct integer labels \(Z\) have model center \(y_*=(Z+a/q)/V\in[0,1)\), true center \(y=y_*+\Delta/V\) and weights \(w\in[0,1]\). Retain only labels with \(\gcd(qZ+a,V)\le H_V^h\). Sum over ordered pairs with equal model center and \(|y-y'|\le C(\rho_V+\rho_{W})\). Then
\[
 \sum w w'\min(\rho_V,\rho_{W})\ll_{C,h}\sum w\rho_V.
\]

## Why it works

CHECKED · Orient by \(H_V\le H_W\) and let \(s=W/(V,W),\ t=V/(V,W)\). Equality gives \(s(qZ+a)=t(qZ'+a)\), so \(q\mid s-t,\ s\le H_W^h,\ t\le H_V^h\). For nonzero bias \(b_V=|\Delta|/(V\rho_V)\) the overlap also gives \(|s-t|\le C(s/b_V+t/b_W)\).

When \(H_W\le H_V^{1/(3h)}\), \(s+t\le2H_V^{1/3}\). Either \(q>s+t\) or at large heights both biases are at least half their respective heights. In either case \(s=t\), hence the same row. Bounded heights permit boundedly many ratios. Otherwise \(b_W\asymp H_W\), and \(\rho_W/\rho_V=(t/s)b_V/b_W\ll H_V^{1+h}/H_W\). In a dyad \(H_W\asymp D\) there are \(O(H_V^hD^h)\) possible ratios and one partner per ratio. The relative cost is bounded by \(O(H_V^{1+2h}\sum_{D\gtrsim H_V^{1/(3h)}}D^{h-1})=O(1)\) over dyads. Charge to the lower height point, using \(ww'\le w\).

## Limits

PROVED · To move from independent random masks of the same law to a common one, represent each mask by an interval-indicator vector indexed by model centers. Then \(\|\mathbb E b\|^2\le\mathbb E\|b\|^2\). Include unavailable rows as zero. Conditional resampling after a row is recognized can change the law and invalidate this step. CHECKED · Arbitrarily many copies of the same row defeat the bound.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no use seen. Coincidence of group characters gives neither the divisibility relation nor the bias-to-width cost.
