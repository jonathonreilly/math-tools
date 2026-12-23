---
name: Separating cumulants by interlaced time slabs
does: Moves a positive fourth cumulant into four disjoint time intervals using a derivative bound on test profiles.
use_when: A non-Gaussian signal could be entirely supported on coincidences, but a conservation law controls rapidly oscillating sources.
kind: local-to-global
field: Constructive field theory
status: proved
checked: Codex verified the primitive bound, multilinear error, and coefficient count by hand. No replay of the lattice moment bounds.
source: https://github.com/marikgoldstein/qed3-mass-gap/blob/ae798153b56caf21b5efdfac843fa8aeece07744/paper/mass_gap_abelian_higgs_3d.pdf Lemma 11.6 pp. 46–47 and Theorem G(ii) pp. 48, 53. https://github.com/marikgoldstein/qed3-mass-gap/blob/ae798153b56caf21b5efdfac843fa8aeece07744/lean/Paper/PaperRsix.lean#L2085.
found: 2026-12-22
---

## Statement

**PROVED** (profile argument, quantified here). Fix $T>0$ and a centered real random linear functional $X$ on smooth profiles supported in $[0,T]$, with $\|X(u)\|_6\le M\|u\|_2$ and $\|X(u')\|_2\le B\|u\|_\infty$. Extend by continuity to $L^2(0,T)$. If the fourth cumulant of $X(1_{(0,T)})$ is $k>0$, some four smooth profiles with strictly ordered disjoint supports have positive joint fourth cumulant. It suffices to have the moment bounds for the indicated profiles and approximations. For weak limits, require convergence of their joint moments through order four, for example by a common eighth-moment bound with joint convergence in law.

**CHECKED** Choose $n$ divisible by four and smooth translates $u_i$ of a plateau in each open cell of length $T/n$, valued in $[0,1]$. Shrink the ends so $Y=X(\sum_i u_i)$ has fourth cumulant at least $k/2$. Let $A_i=X(u_i)$ and $Y_j=4\sum_{i\equiv j\bmod 4} A_i$. Put $L=4M\sqrt T$. If $48BTL^3/n\le k/4$, an ordered selection of four distinct cells has joint cumulant at least $k/(4n^4)$.

## Why it works

**CHECKED** The difference profile for $Y_j-Y$ integrates to zero in each group of four cells. Its primitive has size at most $3T/n$. Thus $\|Y_j-Y\|_2\le3BT/n$. In the fourth moment minus three pairings, replacing one entry costs at most $4L^3$ times that entry's $L^2$ error by Hölder. Replace all four. Expand the resulting positive joint cumulant by multilinearity. There are $(n/4)^4$ terms of weight $4^4$ from four distinct cells, and symmetry permits reordering.

**PROVED** In QED the observable is the spatial curvature with fixed smooth spatial smearing. Closedness exchanges a time derivative for spatial derivatives on the fixed smear. Gaussian domination supplies the norm bounds.

## Limits

**CHECKED** Merely disjoint unions of intervals would leave time ordering unresolved. The expansion into individual cells is essential. Independent point noise can violate the derivative estimate. A nonzero separated cumulant does not establish scattering.

## Tried on

- **ARGUED · Pure Yang–Mills in four dimensions (2026-12-22), open.** Try a conserved stress-tensor component with spatial smearing, after checking contact terms. Reject if the variance for time derivatives with bounded primitives grows with frequency or cutoff. Covariant Bianchi alone gives commutators, and a single color component is not gauge invariant.
- **ARGUED · Non-Gaussian continuum limits of gauge fields (2026-12-22), worked in the source.** I see no distinct open problem with both estimates already supplied.
