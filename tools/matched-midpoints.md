---
name: Disjoint midpoint sets by common transport targets
does: Realizes cellwise Brunn–Minkowski volume with no overlap loss and controlled second moments.
use_when: Separate lower volume estimates cannot be summed because the translated pieces may overlap.
kind: bound
field: Geometric analysis
status: proved
checked: Codex checked ordering of weighted cells and the quantile inequality including repeated targets
source: https://arxiv.org/pdf/2612.37358 Lemma 5.1 pp. 12–13
found: 2026-12-29
---

## Statement

PROVED. Given compact \(F,G\subset\mathbb R^n,\ n\ge2\), positive masses \(m_i\) in a finite list summing to \(|F|\), \(|G|=q|F|,\ q\ge0\), and points \(x_i,z_i\), choose compact partitions modulo null sets \(F_i,G_i\) of volumes \(m_i,qm_i\) minimizing total squared distances to \(z_i\) separately in each set. There are such choices and pairwise disjoint modulo null sets compact \(L_i\subseteq(F_i+G_i)/2\) with
\[
|L_i|=m_i((1+q^{1/n})/2)^n,\qquad
2M(L_i,(x_i+z_i)/2)\le M(F_i,x_i)+M(G_i,z_i),
\]
where \(M\) is root mean square distance from the indicated point. At \(q=0\) ignore \(G\), take \(G_i=\{z_i\}\) with zero radius.

## Why it works

PROVED. On each source choose cells minimizing \(|y-z_i|^2-\lambda_i\). Minimize the integral of the opposite maximum minus the mass-weighted sum of \(\lambda_i\). Normalizing their maximum to zero gives coercivity. Distinct targets have null tie planes, so stationarity prescribes the volumes. Merge equal targets and split again by parallel slabs in the same order.

CHECKED. For two targets, the separating inequalities in both sources use the same normal. Averaging the two thresholds separates their midpoint sets. Trim each midpoint set from the outside about the indicated center to the required volume. CITED Brunn–Minkowski applied to the nearest fraction \(p\) of each input gives at least fraction \(p\) of this target volume within half the sum of their quantile radii. Trimming preserves that lower bound. Take \(L^2(0,1)\) norms of the quantiles.

## Limits

ARGUED. The centers used for the cost must agree between partitions. Arbitrarily preassigned cells need not have the separation. I did not check the entire iterated nodal-set estimate.

## Tried on

- ARGUED · Yang–Mills (2026-12-29), no direct use. Link interpolation is not an affine midpoint with a common Euclidean volume law. Compact group charts alone would cost a distortion per link.
- ARGUED · Nodal measure bounds in the Yau problem (2026-12-29). Test the overlap estimate in fixed low dimension. This is the source application, with no independent verdict on the claimed counterexamples.
