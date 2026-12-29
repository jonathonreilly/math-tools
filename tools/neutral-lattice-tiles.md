---
name: Neutralizing translated lattice tiles with an exact point count
does: Produces independent cells of exact population and zero mean discrepancy while controlling the long-range Gaussian energy.
use_when: The lattice has good local energy but independent shifts violate a global count or introduce long-wavelength errors.
kind: construction
field: Discrete energy and discrepancy theory
status: proved
checked: Codex checked the mass repair, both Gaussian scales and the small-frequency integrability. Global crystallization inputs not checked.
source: https://doi.org/10.5281/zenodo.25646307 §§3–5, Lemmas 4.1 and 5.1, pp. 7–9 and Appendices B–C, pp. 14–16
found: 2026-12-27
---

## Statement

**PROVED** Let \(d\ge2\), \(\Gamma\subset\mathbb R^d\) a covolume-one lattice. Assume every translate of \(\alpha\Gamma\), \(\alpha\ge1\), has counting error at most \(C\log^d(2T)\) relative to density \(\alpha^{-d}\) on axis-parallel boxes of side lengths at most \(T\), \(T\ge2\). On \(Q=[0,L)^d\) for sufficiently large integral \(L\), set
\[
\rho=1-2C L^{-d}\log^d(2L),\qquad \alpha=\rho^{-1/d}.
\]
Translate \(\alpha\Gamma\) uniformly modulo itself, restrict to \(Q\), and add independent uniform points conditional on the translate until there are \(L^d\). Let \(\mu\) be the counting measure minus Lebesgue measure there. Almost surely \(\mu(Q)=0\) and the points are distinct, and \(\mathbb E\mu=0\). Then
\[
L^{-d}\mathbb E\iint e^{-\pi t|x-y|^2}d\mu(x)d\mu(y)
\lesssim_{C,d}
\begin{cases}
tL^{2-d}\log^{2d}(2L),&0<t\le L^{-2},\\
t^{d/2}\log^{2d}(2t^{-1/2}),&L^{-2}\le t\le1.
\end{cases}
\]
Independent copies have zero expected cross energy for any bounded deterministic pair kernel.

## Why it works

**CHECKED** The deficit lies between \(C\log^d(2L)\) and three times this. Its mean is \((1-\rho)L^d\), so adding the points repairs the intensity exactly. Every anchored sub-box discrepancy is at most \(6C\log^d(2L)\). Integrate by parts once per coordinate in each variable, expressing the measure through its anchored box masses. At \(tL^2\le1\) all terms with no derivatives in either whole variable vanish. A coordinate differentiated once costs \(1-e^{-\pi tL^2}\) after absolute integration, and one differentiated in both variables costs at most \((2\pi+4\pi^2)tL^2\). At least one such factor occurs.

At the second scale subdivide into boxes of width between \(U/2\) and \(U=t^{-1/2}\). The added count in a box is conditionally binomial with mean \(O(\log^d(2U))\). The maximal discrepancy there thus has second moment \(O(\log^{2d}(2U))\). Mixed kernel derivatives after integration cost \(O(e^{-c|i-j|^2})\) for box indices \(i,j\), including the undifferentiated terms. Sum using Cauchy–Schwarz, with \(O((L/U)^d)\) boxes.

**PROVED** In volume-preserving charts the source partitions the remaining seam from the bottom up. Each dyadic child passes less than one unit of mass upward. Extract unit cells at every level and sample one uniform point per cell. The rare large cells are charged by diameter moments.

## Limits

**CHECKED** Integrating the first bound against \(t^{s/2-1}\) up to \(L^{-2}\) costs \(O_s(L^{-d-s}\log^{2d} L)\) for \(s>-2\). The second bound is integrable at zero for \(s>-d\). Without a local discrepancy bound the exact total alone is insufficient. Curvature is handled with \(L\) fixed before taking the flat limit. **CITED** Opposite energy bounds and crystallization criteria in the source are separate theorems.

## Tried on

- **ARGUED** Yang–Mills (2026-12-27), no direct use seen. Independence of cells is built into this sampling scheme. The Wilson law couples cells through their faces.
- **ARGUED** Second-order Riesz energy and crystallization in dimension three (2026-12-27), open. This supplies trial configurations. Compare competing covolume-one lattices at the desired exponent before seeking the harder matching lower bound.
