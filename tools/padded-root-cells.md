---
name: Padded dyadic root certificates with a global zero budget
does: Certify simple crossings even at grid points and upgrade a saturated Gaussian count to the full line.
use_when: Outward point errors are comparable to mesh size and a multiplicity upper bound is available.
kind: computation-to-proof
field: Real analysis and signed Gaussian mixtures
status: proved
checked: Codex checked the mesh proof and the unused-budget counterexample by hand. The imported zero theorem was not replayed.
source: https://doi.org/10.5281/zenodo.25646917 §§2–6, Theorems 2.7, 5.8, 6.4–6.5
found: 2026-12-26
---

## Statement

PROVED, mesh argument in general form. Let \(F\in C^1[L,R]\) be nonzero at both ends with all zeros simple. At mesh \(h=(R-L)2^{-k}\) assume valid interval enclosures for values on points and unit cells within \(Wh\) of the left endpoint value. For any fixed integer number of cells assume derivative enclosure diameters tend uniformly to zero on such spans. Then for all large \(k\) the interval tiles by bounded integer spans each proving either absence of roots by value exclusion or exactly one root by strict opposite endpoint signs and derivative exclusion.

CITED (Theorem 2.7, imported). For \(F=\sum b_i p_{v_i}(x-\mu_i)\), \(p_v\) the centered normal density of variance \(v>0\), merge identical pairs and discard zero coefficients, leaving a nonempty list. Count adjacent coefficient sign changes \(V\) among maximal variances in mean order. For each smaller variance \(t\) put \(H_t(x)=\sum_{v_i>t} b_i p_{v_i-t}(x-\mu_i)\). The total real multiplicity is at most
\(V+2\#\{i:v_i<\max v,\ b_iH_{v_i}(\mu_i)<0\}\).
PROVED. Finding this many disjoint crossings excludes every other real zero.

## Why it works

CHECKED. Simplicity and compactness give finitely many separated neighborhoods with \(|F'|\ge m>0\). For each zero round its grid coordinate outward both ways and pad by an integer \(K>W/m\). The span is at most \(2K+1\). Each endpoint clears error even when the root is a grid point. The remaining unit cells clear by distance at least \(Kh\) or a positive compact minimum. This proves existence and permits a finite tiling search at each depth.

## Limits

The paper supplies enclosures for rational Gaussian data. Tangencies defeat the sign test. CHECKED. The common-center sum \(-2p_9+p_4\) is negative since \(p_4/p_9\le3/2\), yet its budget is two. Adding \(p_3\) makes the center positive and tails negative while \(H_3(0)>0\) since \(1>2/\sqrt6\). Unused capacity matters. No Lean replay of the paper.

## Tried on

- Yang–Mills (2026-12-26) ARGUED. A simple finite-lattice threshold could be bracketed, but no mesh-independent slope or Gaussian zero budget is available. A tangent level kills this test.
