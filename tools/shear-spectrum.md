---
name: Prescribing a singular spectrum by binary shear splittings
does: Realizes any positive product-one spectrum on every leaf of an equal-weight rank-one laminate with barycentre identity.
use_when: A determinant constraint must survive each split and the test energy depends only on singular values.
kind: construction
field: Calculus of variations
status: proved
checked: Codex checked the two by two trace, determinant and barycentre by hand.
source: https://doi.org/10.5281/zenodo.25648200 §3, Lemmas 3.5–3.7, pp. 8–9.
found: 2026-12-26
---

## Statement

PROVED. For \(v_i>0,\ 1\le i\le n,\ \prod v_i=1\), start at \(I_n\). In \(n-1\) rounds replace each \(F\) by the equal mixture \(F(I\pm\beta w m^T)\), where \(w,m\) are orthogonal unit vectors and \(\beta\ge0\) can vary per node. One can arrange that every terminal matrix has singular values \(v_i\). Repeated leaves are allowed.

## Why it works

CHECKED. Choose \(a\ge1\ge b\) among the targets and merge them to \(p=ab\). Solve recursively in dimension one less, adding an untouched coordinate. In singular bases the block \(\operatorname{diag}(1,p)\) can become
\(\left(\begin{smallmatrix}1&\pm\sqrt{(a^2-1)(1-b^2)}\\0&p\end{smallmatrix}\right)\).
Its squared Frobenius norm is \(a^2+b^2\) and determinant \(ab\), which fixes both singular values. Pull the shear directions back by the right singular frame. The signs cancel in the mean and orthogonality preserves determinant throughout the segment. Dimension one ends the recursion.

## Limits

The lemma concerns matrix mixtures. To realize them on almost all of a domain the source composes localized volume-preserving diffeomorphisms on constant-gradient regions. I did not verify those smoothing estimates. No simultaneous control of the singular frames is supplied.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no use seen. A nontrivial elementary shear leaves the unitary group immediately.
- Morrey's planar rank-one convexity problem (2026-12-26) — ARGUED, diagnostic only. Each such tree satisfies Jensen for every rank-one convex integrand, so these test distributions alone cannot separate rank-one convexity from quasiconvexity.
