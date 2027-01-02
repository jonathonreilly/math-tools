---
name: Separating two Wilson couplings on a growing patch
does: Detect a small bare coupling mismatch using only local gauge-invariant conditional densities.
use_when: A proposed change of cutoff family relies on contiguity of all events on a common patch.
kind: counterexample
field: Lattice gauge theory
status: claimed
checked: CHECKED by Codex · derived the local likelihood test, the good-staple estimate and an explicit variance lower bound
source: https://hexagonmath.org/2612.09602v1 · Motivation only, Plane-to-Cylinder Transfer on Movable Squares, one-sided contiguity. The Wilson result is derived here
found: 2026-12-29
---

## Statement

CHECKED here by hand. Consider the SU(2) Wilson probability laws on periodic four-dimensional hypercubes of side at least three, with product Haar probability, one term per unoriented plaquette, density proportional to
\(\exp[-\beta\sum_p(1-\mathrm{Re\,tr}(U_p)/2)]\).
Compare two sequences at \(\beta,\beta'\to\infty\). In each pair identify a common patch containing \(n\) specified links and all their incident plaquettes, with identical incidence and orientations, and no plaquette sharing two specified links. The volumes may differ. If
\[
 n\left(\frac{\beta'-\beta}{\max(\beta,\beta')}\right)^2\longrightarrow\infty ,
\]
there are gauge-invariant patch events of probability tending to zero for the first law and one for the second. Hence neither direction of contiguity on all such events holds.

## Why it works

**Most staple norms are large.** Put \(V=L^4\) and \(S=\sum_p(1-\mathrm{Re\,tr}(U_p)/2)\). With all \(4V\) links within quaternion distance \(\beta^{-1/2}\) of the identity, each plaquette has cost at most \(8/\beta\) by telescoping and \(1-\mathrm{Re\,tr}(g)/2=|1-g|^2/2\). Haar measure of the link ball is at least \(c\beta^{-3/2}\) for \(\beta\ge1\), by the three-dimensional sphere chart. Thus \(-\log Z\le C V(1+\log\beta)\). Convexity of \(\log Z\) and \(Z(0)=1\) give \(\beta E_\beta S\le-\log Z\). By lattice symmetries each plaquette has expected cost \(O((1+\log\beta)/\beta)\), uniformly in the side.

At a specified link \(x\), the sum of its six half-traces equals \(x\cdot b\) in unit quaternion coordinates, with \(b\) a sum of six unit staples formed from the other links. If \(r=|b|<3\), these six costs sum to more than 3. Markov's inequality first on each link and then on the number of failures shows at least \(n/2\) norms are \(\ge3\) with probability tending to one under either law. No independence is used here.

**Separate conditionally.** Given the other patch links, the specified links have independent conditional densities proportional to \(e^{\beta x\cdot b}\). All incident terms are observed, so integrating out the rest of the box changes only the law of the conditioning variables. For \(r>0\) write \(s=1-x\cdot b/r\in[0,2]\). Under the tilt \(t=\beta r\), its density is proportional to \(e^{-ts}\sqrt{s(2-s)}\) by spherical sections. For \(t\ge1\) the variable \(u=ts\) has density proportional to \(e^{-u}\sqrt{u(2-u/t)}\) on \([0,2t]\). Each interval \(I_1=[1/8,1/4], I_2=[1/2,1]\) has probability at least
\[
 a_i=\frac{\int_{I_i}e^{-u}\sqrt u\,du}{\int_0^\infty e^{-u}\sqrt{2u}\,du}>0.
\]
Two independent copies give \(\mathrm{Var}_t(s)\ge v/t^2,\ v=a_1a_2/16\). This variance is the second derivative of the log normalizer. Midpoint convexity after subtracting a quadratic therefore bounds the single-link square-root affinity by
\(\exp[-v(\beta'-\beta)^2/(8\max(\beta,\beta')^2)]\) whenever \(r\ge3,\ \min(\beta,\beta')\ge1\).

Multiply conditional affinities on the good event. Declare the second law when its conditional product density exceeds the first. Each conditional error is bounded by the integral of the smaller density, hence by the affinity product, at most \(\exp[-vn(\beta'-\beta)^2/(16\max(\beta,\beta')^2)]\). The test uses only invariant action terms and staple norms. Add the probability of the bad event under the respective law.

## Limits

This necessary scale for full patch contiguity is not sufficient. Common lattice coordinates are essential. It says nothing about pushforwards after smoothing or about a fixed finite family of observables. No assertion that the lane's two actual trajectories have the required mismatch. The continuous inequalities have not been formalized.

## Tried on

- Yang–Mills (2026-12-29) · CHECKED · Worked as a rejection test. In a common interior four-cube of side \(D\) in lattice units, choose one link orientation on a grid of spacing three away from its boundary. Then \(n\) is of order \(D^4\). For full local contiguity the relative discrepancy must be \(O(D^{-2})\), since an unbounded scaled discrepancy has a divergent subsequence. Agreement of leading slopes alone is insufficient. ARGUED · Try [rotation transfer](rotation-contiguity.md) only on the smaller family of smoothed effects actually needed. The same conditional separation mechanism applies to Abelian rotors and cannot explain mass generation.
