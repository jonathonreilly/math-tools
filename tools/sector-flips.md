---
name: Counting low-energy states by reversible sector flips
does: Converts cheap flips into lower bounds on strictly positive spectral weight and on trace multiplicity.
use_when: A local symmetry change may produce a zero mode unless the other sector is separated.
kind: decay-and-gaps
field: Quantum spin systems
status: proved
checked: CHECKED the perturbation argument, spectral window and multiplicity factor by hand.
source: https://hexagonmath.org/2612.05758v1 §§2–3, ring compression, reversal cost and window count
found: 2026-12-22
---

## Statement

PROVED mechanism, CHECKED abstract form. Let $H$ be finite-dimensional self-adjoint with minimum $E_0$ of multiplicity $d$. Let $m$ commuting sign involutions commute with $H$, all sign sectors nonempty. Each unitary $U_i$ toggles just sign $i$ with $\|U_i^*HU_i-H\|\le B$. Suppose changing any one sign from preferred to unfavorable raises the sector minimum by at least $b>0$ regardless of the other signs. Then for $1\le k\le m$,
$$\mathrm{Tr}\,1_{[kb,kB]}(H-E_0)\ge d\binom mk,\qquad
\mathrm{Tr}\,e^{-s(H-E_0)}\ge d(1+e^{-sB})^m\quad(s>0).$$
For any normalized ground vector, the spectral probability of its single flip in $[b,2B]$ is at least $3/4$.

## Why it works

CHECKED. Correct signs one at a time to get the lower edges. An ordered product of $k$ flips changes $H$ by at most $kB$ by telescoping. It embeds the whole ground space into the chosen sector. Min–max gives $d$ eigenvalues there. Distinct subsets give orthogonal sectors even when windows overlap. The single-flip second moment is at most $B^2$.

PROVED source of strictness. In the six-spin ring the open-chain ground projection $P$ compresses the missing bond $K$ to $\gamma WP$, $W$ the flux sign, $0<\gamma\le1$, by positivity on a four-state square. Both signs minimize the open chain. With an independent rest Hamiltonian and perturbation of norm at most $\delta$, comparison with a product trial state in each sector bounds leakage by $\sqrt{2\delta/g}$ for the open-chain gap $g$. A norm-one bond expectation changes from $\gamma W$ by at most $3\sqrt{2\delta/g}$. Keep this below $\gamma/2$. If the flip difference is $2(JK+J'K')$, $\|K'\|\le1$, $\theta t<|J|\le t$, $0<\theta<1$, $|J'|\le\gamma\theta t/4$, the sign opposite to $\mathrm{sgn}(J)$ can lower its energy by at least $\gamma\theta t/2$, while $B=3t$ works.

## Limits

ARGUED. The lower sector premise must hold with all other signs fixed. A low Rayleigh quotient alone can be ground-state overlap. The ring's disordered event, ground projection calculation and large-volume probabilistic estimates were not formally replayed.

## Tried on

- Yang–Mills (2026-12-22). CHECKED a [conditional obstruction](../work/2026-12-22/b05/trace-test.md). Even one orthogonal low-energy transfer state can rule out the desired finite-box estimate. Test an electric flux sector on the same periodic box, with multiplicity. No cheap physical flip was established. Local plaquette signs are not conserved Kitaev fluxes.
- Spectral gap in quantum spin models (2026-12-22). PROVED source application. Two independent small bonds suffice on a favorable ring. The argument does not yield a gap for a clean model.
