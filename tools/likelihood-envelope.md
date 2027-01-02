---
name: A common cost primitive for Brownian search
does: Turn a controlled stopping cost into a largest separately convex minorant of boundary data.
use_when: Each observation moves one unnormalized likelihood and costs are linear in the posterior.
kind: comparison
field: Stochastic control
status: proved
checked: CHECKED by hand the generator and chord inequality. No audit of the switching thresholds.
source: https://hexagonmath.org/2612.09464v1 §2 eqs. (5)–(8), Lemma 6 and Thm 7, pp. 4–6
found: 2026-12-29
---

## Statement

PROVED. For \(n\ge2\) positive initial likelihood weights \(z\), set \(S=\sum z_i,\ p=z/S,\ 1/n<b<1\). Under a Brownian reference law observe a predictable label \(i\), evolving just \(dZ_i=\sqrt2 Z_i\,dW\). Under the mixture with density \(S(Z_t)/S(z)\), pay \(\sum_k c_{ik}p_k\) per time, \(c_{ik}>0\), to first \(\max p_k\ge b\). Write \(V(p)\) for minimum expected cost as an infimum over weak policies. With
\[
 G(z)=\sum_i(c_{ii}z_i-\sum_{k\ne i}c_{ik}z_k)\log z_i
\]
the function \(G+SV(p)\) on \(\max z_i<bS,\ z_i>0\) is the largest separately convex function continuous up to the positive stopping boundary, at most \(G\) there, with \(|H-G|\le CS\) for some finite \(C\). The same infimum results with fractional time allocations (generator \(\sum\alpha_i z_i^2\partial_{ii}\), convexly mixed cost).

## Why it works

CHECKED. Each \(z_i^2 G_{ii}=\sum_k c_{ik}z_k\). Thus after changing measure the drift pays exactly the cost. Separate convexity gives a stopped submartingale after local smoothing. Conversely play one coordinate until it hits either endpoint of an interior segment. Its bounded reference martingale gives linear hitting weights. Attach nearly optimal continuations there to get the chord inequality. PROVED in §2, repeatedly testing a leader between \(1/(2n)\) and \(b\) gives bounded expected time and vanishing cost near exit, justifying the boundary condition.

## Limits

A candidate affine along chosen controls needs nonnegative curvature along every permitted coordinate. Negative curvature in an unused direction can give a better short experiment. The growth condition controls localization. No general switching formula was verified here.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED, no direct use. A family of Wilson links shares plaquettes, so a change in one link is not a single likelihood-coordinate martingale.
