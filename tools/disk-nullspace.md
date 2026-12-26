---
name: Finding hidden bulk operators by disk sewing
does: Search for bulk dimensions as rank losses in a boundary-only linear system before fitting bulk couplings.
use_when: Boundary data are tractable but some bulk modes have zero one-point functions.
kind: other
field: Two-dimensional conformal bootstrap
status: tested-only
checked: CHECKED by Codex for homogeneity, normalization ambiguity and spin sensitivity only
source: https://arxiv.org/pdf/2612.41365 · pp. 2–4, Table III, (1)–(6)
found: 2026-12-26
---

## Statement

**CITED** numerical procedure. Fix the fitted central charge and boundary primary weights and ordered three-point coefficients $c_{ijp}$ of a two-dimensional unitary boundary conformal theory with Virasoro symmetry. For a finite set of exchanges $p$, boundary pairs $i,j$, and angles $0<\theta<2\pi$, test a trial bulk dimension $\Delta\ge |J|$, integer spin $J$, with weights $(\Delta\pm J)/2$. Form
$$M_{(ij\theta),p}=c_{ijp}V^{ij}_p(\theta)-(-1)^Jc_{jip}V^{ji}_p(2\pi-\theta).$$
$V$ is the chiral four-point Virasoro block on the doubled disk with bulk insertion at the center and mirror at infinity, boundary insertions at angles $\pm\theta/2$, continued along the indicated arc from the leading power $\theta^{h_p-h_i-h_j}$ with coefficient one. With this finite ansatz, nonzero bulk-to-boundary coupling vector $B$ solving the sampled one-bulk sewing equations exists exactly when the matrix lacks full column rank. A small minimum residual on unit vectors suggests a candidate.

## Why it works

**CHECKED.** Cutting along either boundary arc makes the difference linear in $B$ with a half-turn phase. Keeping the whole null vector permits $B_0=0$. For a simple solution, compare two identical normalized bulk insertions in the bulk and boundary channels. The bulk identity coefficient is fixed, whereas the boundary product scales quadratically in $B$. Once normalized, mixed sewing is linear in the bulk three-point coefficients. Test new probes and modular invariance on points withheld from the fit. The torus trace contains phases $e^{2\pi iJ\Re\tau}$, so off-axis points distinguish opposite-spin pairs from two scalars at the same dimension even when a thermal trace does not.

## Limits

The sewing laws are **CITED**. A truncated matrix with fewer rows than columns has automatic null vectors. Heavy omitted terms, block normalization and degeneracies can mimic a root. I did not rerun fits or tensor networks. Neither existence nor uniqueness of a full conformal theory follows.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** No direct Virasoro sewing input. A finite probe list may miss an entire low-energy sector.
- **ARGUED · Compact irrational conformal theories with only Virasoro symmetry above central charge one (2026-12-26), open.** Demand persistence with rising spin and dimension cutoffs. The candidate fits do not exclude arbitrarily heavy currents.
