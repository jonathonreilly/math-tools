---
name: Thinning a local vector by shifted collars
does: Finds a grid whose deletion costs little norm from estimates on products of distinct conditional fluctuations.
use_when: One can rule out simultaneous dependence on several separated cuts but no single cut is known to be cheap.
kind: multiscale
field: Statistical mechanics and operator theory
status: proved
checked: Codex checked the noncommuting word count and scale exponents. The Ising product bound is cited.
source: https://doi.org/10.5281/zenodo.25646184 §2.2(b) and §3, Lemma 3.1 and Proposition 3.2, pp. 4–6
found: 2026-12-27
---

## Statement

**PROVED** (explicit error version of the proof). For orthogonal projections \(Q_1,\ldots,Q_q\), \(P_j=I-Q_j\), \(1\le k\le q\), assume \(\|P_{i_k}\cdots P_{i_1} f\|\le\eta\|f\|\) for every ordered tuple of distinct indices. Then
\[
\min_j\|(I-Q_j)f\|\le (\eta+\tbinom{k}{2}/q)^{1/(2k)}\|f\|.
\]
The good index may depend on \(f\). For a square of diameter \(r\) take \(q=\lfloor r^{1/5}\rfloor\) equally phased translates of a grid of pitch \(r/4\), deleting strips within \(5\sqrt r\) of grid lines. For large \(r\), each ball of radius \(r^{1/3}\) meets at most two different collars. If \(Q_j\) conditions on spins outside that collar, the remaining pieces in the square have diameter at most \(r/4\) in the maximum norm and separation at least \(8\sqrt r\) allowing rounding. Rapidly small \(\eta\) at fixed \(k\) gives loss \(O(r^{-1/(10k)})\).

## Why it works

**CHECKED** Set \(L=q^{-1}\sum P_j\). A union bound on pairs of positions gives at most \(\binom{k}{2}/q\) repeated-index words in the normalized expansion of \(L^k\). Their norms cost at most one. For unit \(f\), \(\langle f,Lf\rangle\le\|L^kf\|^{1/k}\) by spectral moments. The left side averages squared losses. No commutation was used. Grid phase spacing is of order \(r^{4/5}\), larger than the collar thickness.

**PROVED** The source thins at dyadic scales and compares the pieces with independent copies. Below twice a pre-existing gap only one nonvacuum factor survives. Near orthogonality of errors at the same scale and summability over scales keep a bounded squared-norm budget.

## Limits

**CITED** The distinct-word estimate and quasi-locality of the energy filter are major inputs. To trim the exterior of the square too, one needs the source's separate locality estimate for nested conditional expectations. The bound deteriorates if \(k\) grows with refinement.

## Tried on

- **ARGUED** Yang–Mills (2026-12-27), open as a test for missed modes. Use conditional expectations in the gauge-invariant row space, with widths in physical units. For an energy ceiling \(y\), first test the norm of distinct products on localized states with energy at most \(y\) as the mesh shrinks. A bounded-away-from-zero product for every fixed \(k\) defeats the rapid-error premise. Test sector flux observables first. Do not assume the two-excitation cutoff used downstream.
