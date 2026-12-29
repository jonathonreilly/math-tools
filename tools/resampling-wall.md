---
name: Overlap from a sparse resampling wall
does: Exclude disjoint nearly invariant laws using a coupling with few expected disagreements on one separator.
use_when: Volume disagreement is subextensive but direct coupling of entire configurations is too costly.
kind: decay-and-gaps
field: Ising dynamics
status: proved
checked: CHECKED the density-ratio cost, Jensen direction and resampling errors by hand.
source: https://doi.org/10.5281/zenodo.25651325 pp. 6–8, Lemmas 4.1–4.2 and Proposition 5.1
found: 2026-12-26
---

## Statement

PROVED mechanism. CHECKED quantitative form. Split a finite spin system into wall \(V\) and complement \(U\). Let \(K_A\) redraw all spins on \(A\) from one positive Gibbs specification given the rest. For two input laws \(\rho,\rho'\) write \(\epsilon_A(\nu)=\|\nu K_A-\nu\|_{\rm TV}\), using TV in \([0,1]\). Couple their wall marginals. Suppose the two conditional \(U\)-densities have ratio between \(\exp(\pm C D)\), where \(D\) is the wall mismatch count. Then
\[
 1-\|\rho-\rho'\|_{\rm TV}\ge e^{-C E D}
 -\sum_{\nu\in\{\rho,\rho'\}}(\epsilon_U(\nu)+\epsilon_V(\nu))
\]
with the sum over both inputs. For Ising log weight \((\beta/2)\sum\sigma_i\sigma_j\) plus fixed fields, maximum degree \(d\), take \(C=2\beta d\).

## Why it works

CHECKED. Each changed incident edge costs at most \(\beta\) before normalization. Couple the new interiors maximally, then use the same wall draw on interior agreement. Jensen bounds the overlap from below. TV contraction and telescoping pay the errors. In a box of side \(n\), a coupling with \(o(n^3)\) expected mismatches gives some translate of a grid of period proportional to \(n\) with \(o(n^2)\) wall mismatches. Errors \(e^{-cn^2}\) then contradict disjointness.

PROVED upgrade. If each single update moves the law by at most \(\epsilon\) and \(k\) random updates on a block mix within \(\eta\) uniformly in the exterior, its resampling error is at most \(k\epsilon+\eta\). The paper controls \(k\) using the maximal cut of an ordering. To exclude a small reversible gap, apply to the two sides of a low-flow cut.

## Limits

Excluding disjointness is far weaker than overlap near one. The endpoint coupling in this paper uses attractive spin order and phase concentration. Its dynamics gap is different from the quantum transfer gap. No independent Wulff or mixing-time proof.

## Tried on

- Yang–Mills (2026-12-26). ARGUED, open as a separator idea. A raw cost proportional to coupling times wall area misses the target. Try coupling after gauge averaging and retaining only differences that affect the far observation. See [the residual test](residual-wall.md). Reject if the remaining cost grows with cutoff.
- Low-temperature Ising mixing (2026-12-26). ARGUED, untested for other domains. Check whether each candidate bottleneck law is confined to the same pure phase.
