---
name: Polynomial rigidity from exact shell averages
does: Extend a polynomial-growth function on an irregular Delone set to a unique polynomial.
use_when: Every occupied radius satisfies the same mean identity but there is no lattice translation action.
kind: rigidity
field: Discrete geometry
status: proved
checked: Codex checked the derivative decay, interpolation and uniqueness by hand
source: https://hexagonmath.org/2612.05698v1 Lemma 5, pp. 13–14, application pp. 15–20
found: 2026-12-22
---

## Statement

PROVED. Let \(P\subset\mathbb R^m\) be uniformly separated and relatively dense (minimum spacing positive, covering radius finite). Let \(u:P\to\mathbb R^m\) be \(O((1+|p|)^s)\) for an integer \(s\ge3\), and \(0\le\lambda\le1\). For every \(p\in P\) and every \(r>0\) with a nonempty shell suppose
\[
 \operatorname{avg}_{y\in P,\ |y-p|=r}(u(y)-u(p))=-\lambda r^2p/2 .
\]
Then \(u\) is the restriction of a unique polynomial map of degree at most \(s\).

## Why it works

Take a smooth nonnegative radial cutoff equal to one on the unit ball and zero beyond radius two. At \(x\), average \(u(y)+\lambda|y-x|^2x/2\) with weights \(\eta((y-x)/T)\), dividing by the weight sum. Every such smooth average equals \(u\) on \(P\) by shells.

CHECKED. The denominator is comparable to \(T^m\) by packing and covering, and its derivatives of order \(j\) are \(O(T^{m-j})\). On compact sets the numerator has bounds \(O(T^{m+s-j})\) since the correction has degree three. Differentiate the quotient identity inductively. Derivatives of order \(s+1\) are \(O(T^{-1})\), so Taylor polynomials through degree \(s\) converge at every node to its prescribed value. No nonzero polynomial vanishes on \(P\), since nodes within a bounded distance of points going to infinity on a ray recover its leading form. Consequently finitely many evaluations determine the coefficients and force convergence.

## Limits

Identities on nearest neighbours alone do not give the interpolation. The paper obtains polynomial growth from inward comparisons preserving shell classes, then uses a second moment to force a leading symmetric-gradient equation. I did not check every step of the spherical blow-up or fixed-size classification.

## Tried on

- ARGUED — Yang–Mills (2026-12-22), no direct use. Hypercubic invariance does not imply exact all-radius shell means. A single failed radius kills the interpolation.
