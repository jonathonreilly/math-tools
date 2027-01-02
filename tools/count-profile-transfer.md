---
name: A count-profile test for replacing exact readings
does: Transfer minimax guarantees to heterogeneous repeated data using the weighted omission probability at each site.
use_when: A random design trades coverage for replication and exact estimators can be evaluated on sign inputs.
kind: comparison
field: Statistical decision theory
status: proved
checked: CHECKED by Codex · checked orthogonality, the square completion and the singular count convention
source: https://hexagonmath.org/2612.09589v1 · §§2 and 4, transfer theorem and centered expansion, correlated-readings appendix
found: 2026-12-29
---

## Statement

PROVED. An observed finite random design independent of the unknowns gives counts \(k_j\ge0\) and a linear target \(\sum b_j x_j\) with possibly design-dependent vector coefficients and positive semidefinite quadratic loss. Means \(x_j\in[-1,1]\) are fixed. Compare exact means at selected sites to the first \(k_j\) readings of site sequences independent across sites and of the design. Readings at site \(j\) have mean \(x_j\), second moment at most one, and distinct-pair covariance at most \(\lambda(1-x_j^2),\ 0\le\lambda\le1\). Include deterministic sign populations in the model.

Write \(a_{jk}=E[\|b_j\|^2 1_{k_j=k}]/E\|b_j\|^2\), ignoring zero denominators. Put \(\nu_k=k/(1+(k-1)\lambda)\) for \(k>0\). If \(C\ge1\) and for every relevant site
\[
 \sum_{k>0:a_{jk}>0}a_{jk}/(C\nu_k-1)\le a_{j0}
\]
(a pole costs infinity), then \(R_{\rm exact}\le R_{\rm repeated}\le C R_{\rm exact}\) for worst-case expected squared risks minimized either over all measurable rules or over linear rules in both experiments.

## Why it works

CHECKED. Extend the exact rule from sign vertices by multilinear interpolation, then evaluate at site averages. Center the expansion at \(x\). Independent sites make distinct subsets orthogonal. For subset size at least two the exact sign variance term dominates its repeated counterpart because each variance shrinks by \(1/\nu_k\) or better. For a singleton coefficient \(u\), completing the square bounds \(C\|u-b\|^2-\|u\|^2/\nu_k\) below by \(-C\|b\|^2/(C\nu_k-1)\). A missing site pays \(C\|b\|^2\), with both terms multiplied by \(1-x_j^2\). The profile exactly balances these charges. For the reverse direction repeat deterministic signs, then use Jensen on the sign interpolation.

## Limits

Second moment is for each reading. Cross-site independence is essential. Sharpness is across designs sharing a common profile, not for each individual design. I did not verify the whole lower-bound allocation.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED · No use for a proof from correlated gauge samples. Even perfect risk transfer would leave the continuum statement unproved.
