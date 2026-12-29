---
name: A winding decoder as an obstruction to likelihood truncation
does: Use a local error bound to prove an exponentially small affinity and quantify how much of a partition ratio any clipped estimator loses.
use_when: Two gluings differ by a global sign that survives noisy local reports, even with dependent errors.
kind: counterexample
field: Statistical mechanics and error correction
status: proved
checked: Codex checked the disjoint cycle charge, majority estimate, Hellinger split and moment inequalities by hand. No independent proof of all Wilson reflection estimates.
source: https://zenodo.org/records/25653821/files/01_The_Yang_Mills_Mass_Gap.pdf?download=1 (Paper I pp. 55 and 58–62, equation (14))
found: 2026-12-26
---

## Statement

PROVED mechanism. Under each of two laws the true signs on the edges of each of \(n\) disjoint \(W\times T\) torus grids are flat (product one on every face), with the same time holonomy bit on all planes, opposite between laws. Assume the reports are measurable from the observation and that under either law, for every prescribed set of \(k\) distinct reports across the planes, the probability all are wrong is at most \(p^k\). For \(8\sqrt p<1\) put
\[
 \epsilon=2^n\left[WT(8\sqrt p)^W/(1-8\sqrt p)\right]^{\lceil n/2\rceil}.
\]
There is a test of the bit with error at most \(\epsilon\) under each law, so their affinity \(H=\int\sqrt{d\nu_0\,d\nu_1}\le2\sqrt\epsilon\). If the densities are obtained from positive weights \(W_i\) relative to a common measure, with finite integrals \(Z_i>0\), put \(L=W_1/W_0,\ R=Z_1/Z_0\). Then for \(0\le Y\le\min(L,M)\)
\[
 E_0Y/R\le\sqrt{M/R}\,H,\qquad E_0[(L/R)^2]\ge H^{-2}.
\]

## Why it works

CHECKED. In each plane choose a flat labeling nearest to the reports in Hamming distance, allowing every holonomy. If its time bit is wrong, the dual edges of disagreement with truth form an even graph containing a cycle of odd spatial winding and length \(k\ge W\). Toggling this cycle preserves flatness. At least half its reports must be erroneous by minimality. Pay \(WT4^k\) walks and \(2^k\) error subsets. A wrong majority needs at least \(\lceil n/2\rceil\) planes. Apply the prescribed-set bound to the union of their chosen reports before summing. No independence is required.

Split the affinity into the two decision regions and apply Cauchy–Schwarz separately. Now \(E_0\sqrt{L/R}=H\), \(Y\le\sqrt{ML}\). Hölder at powers \(1/2,2\) with weights \(2/3,1/3\) gives the second moment bound.

## Limits

PROVED application. On a four-dimensional SU(2) periodic Wilson lattice with comparable power-of-two sides \(A,W,C,T\ge4\), observe the unordered pair of raw link matrices on each edge. Compare two independent copies with a single copy glued across the time seam to double the length. For each fixed \(x_1,x_3\) infer relative sheet labels of direction-one links from faces in orientations 12 and 14. At threshold \(\delta=\beta^{-1/2}\) report the relation from the unique complementary pair of face products each with \(1-\operatorname{tr}U/2\le\delta\), breaking ambiguities arbitrarily.

PROVED. From any \(k\) reports select at least \(k/32\) on disjoint vertices. A false product leaves an unmatched Haar vertex rotation and costs \(O(\delta^{3/2})\) per face. For prescribed bad true faces select their lifts, then an orientation, component and parity class retaining at least a sixteenth. Reflected copies cost \(\rho=C_0\beta^6e^{-\beta\delta/4}\) per retained face. The full spread contains at least a quarter as many distinct bad faces as sites. This gives \(p=(2\rho^{1/16}+14C_1\delta^{3/2})^{1/32}\le\beta^{-\eta}\) for some \(\eta>0\) at large \(\beta\). Use \(n=AC\) and \(V_s=AWC\) to get \(H\le e^{-c V_s\log\beta}\).

## Tried on

- Yang–Mills (2026-12-26). PROVED obstruction. Here \(R=Z(2T)/Z(T)^2\). By convexity in time and the [fixed-size estimate](holonomy-log.md) at times four and eight, \(-\log R\le C V_s+\frac32\log\beta+\log(1+\log\beta)\). As \(V_s,\beta\to\infty\), every cap with \(\log^+M=o(V_s\log\beta)\) recovers a vanishing fraction. This kills bounded pointwise lower bounds for these raw observations. A two-slice kernel, an orbit average before pairing or intermediate laws need a separate test.
- Thresholds for toric-code memories under correlated noise (2026-12-26). ARGUED. The same witness applies to prescribed-set noise. A common fault producing a whole winding line with fixed probability disproves the needed bound.
