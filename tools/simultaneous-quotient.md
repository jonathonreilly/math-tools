---
name: One quotient for all tests of a border decomposition
does: Removes a low-rank summand in a Zariski limit while preserving an entire family of sparse bounds.
use_when: The lower-bound test is chosen after the surviving quotient is known.
kind: algebraic
field: Algebraic complexity
status: proved
checked: CHECKED by Codex via a coordinate-free incidence argument and an example where separate witnesses fail.
source: https://hexagonmath.org/2612.08182v2, Lemma Simultaneous quotient, immediately before the section Unequal accuracies and the number of states
found: 2026-12-26
---

## Statement

PROVED for the source's tensor tests. CHECKED abstract version. In \(\mathbb C^{h\times n}\) let \(U\) lie in the Zariski closure of \(L+S\) with \(\operatorname{rank} L\le r<h\), \(S\) having at most \(s\) nonzeros. Fix \(0<p<1\). For an arbitrary family of real nonnegative functionals \(V_\alpha\) on \((h-r)\times n\) matrices assume

- invariance under invertible row operations, subadditivity and Zariski closed sublevel sets,
- \(V_\alpha(v w^\top)\le|\operatorname{supp} w|^p\) for all \(v,w\).

There exists a **single** full-row-rank \((h-r)\times h\) matrix \(Q\) with \(V_\alpha(QU)\le h(s/h)^p\) for every \(\alpha\). It may be taken with orthonormal rows. If the tests extend to \(h\) rows and cannot increase under arbitrary left multiplication between these sizes, the orthogonal projection \(Q^*Q\) satisfies the same bounds on \(Q^*QU\).

## Why it works

For an actual sum pick independent rows killing \(L\). Split \(QS=\sum_i (Qe_i) S_{i,:}\). CHECKED the sum of the \(p\)-powers of the row counts is bounded by \(h^{1-p}s^p\) by concavity. On each chart of the Grassmannian of row planes the representative \(Q\) is regular and all test conditions are closed. Row invariance glues these conditions on overlaps. Intersect all conditions inside the product of the Grassmannian with matrix space. CITED properness of the projective Grassmannian makes the projection closed. Its image contains every actual sum and hence the closure. Orthogonalize only now.

## Limits

Orthogonalization uses conjugation and cannot just be placed inside the algebraic argument. Intersecting images after projection is too weak. For \(U=I_2\), a nonzero row can kill either column separately, while no nonzero row kills both. The paper's Zariski closedness theorem for its spectral tests is CITED and was not rederived.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED no immediate use. Cutoff limits of Hilbert spaces lack the fixed projective parameter space. Numerical norm bounds rarely have Zariski closed sublevels.
- Matrix rigidity (2026-12-26) — ARGUED try simultaneous tests for border rigidity of explicit matrices. Check first whether the tests remain closed under algebraic specialization. Failure of one such test breaks this transfer. Open.
