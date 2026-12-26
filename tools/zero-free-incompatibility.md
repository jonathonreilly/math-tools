---
name: Incompatibility bounds from a scalar zero-free disk
does: Bound the weighted incompatibility operator on every finite subfamily using one common complex activity.
use_when: Hard objects have positive weights and a uniform analyticity radius but no useful uniform log bound.
kind: bound
field: Cluster expansions and spectral theory
status: proved
checked: Codex rederived the walk comparison, spectral extension and orbit refinement by hand. The cylinder zero-free disk and geometric radius lemma remain paper inputs.
source: 237.09 weighted incompatibility https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Polynomial-vacuum-representations-and-bridge-mass-for-honeycomb-walks-September-26-2026/build/sections/localization.tex#L26-L105 · 237.09 oversized polygons https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Polynomial-vacuum-representations-and-bridge-mass-for-honeycomb-walks-September-26-2026/build/sections/localization.tex#L348-L390 · 237.09 zero-free disk https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Polynomial-vacuum-representations-and-bridge-mass-for-honeycomb-walks-September-26-2026/build/sections/complex.tex#L667-L693
found: 2026-12-22
---

## Statement

**PROVED** Let objects have positive summable weights \(w\) and symmetric incompatibility \(I\in\{0,1\}\) including self-incompatibility. Suppose the partition \(Z(z)=\sum_{S\ \mathrm{compatible}}\prod_{p\in S}z w_p\) is zero-free on \(|z|<r\), \(r>0\). For any nonempty finite subfamily \(H\),
\[
 \frac{\sum_{p,q\in H}w_p I(p,q)w_q}{\sum_{p\in H}w_p}\le r^{-1}.
\]
**CHECKED** In fact \(\|(\sqrt{w_p}I(p,q)\sqrt{w_q})_{p,q\in H}\|_{2\to2}\le1/r\). If \(H\) is a union of weight-preserving symmetry orbits each of size at most \(k\), and each object meets an incompatible member of every orbit, then \(\sum_H w\le k/r\).

## Why it works

**CITED** The signed connected-subgraph sum in the log expansion has magnitude equal to the number of acyclic orientations with a unique prescribed source (Greene–Zaslavsky). **PROVED** Each Hamilton path from the prescribed first tuple position gives a distinct such orientation, since it forces the total order. Count positions separately even for identical objects. The \((m-1)!\) orderings against \(1/m!\) give
\[
 m\,|[z^m]\log Z|\ \ge\ v^T A^{m-1}v,\qquad
 v_p=\sqrt{w_p},\quad A_{pq}=v_p I(p,q)v_q,\quad p,q\in H .
\]
The common tuple sign permits restriction to \(H\) without asserting zero-freeness of its partition.

**CHECKED** For odd \(m\), a nonnegative top eigenvector has positive overlap with \(v\) and every spectral contribution is nonnegative. Take roots at fixed \(H\). Cauchy–Hadamard gives the operator bound. Each weighted row in the original coordinates charges at least \(1/k\) of the total, giving the orbit bound. In 237.09 close any finite oversized family under all six rotations *before* embedding in a sufficiently wide cylinder. The paper's six-rotation obstruction applies to the original area-ordered pair. Rotate the pair jointly and, if necessary, invert the relative rotation to reverse the order. Thus every orbit pair meets the hypothesis, improving the paper's \(72/r\) to \(6/r\) in that setting.

## Limits

The radius must be for the object activity, not just the coupling. Fixed-order log coefficients alone are insufficient. The norm does not bound every weighted row by the same constant. The orbit argument needs invariance of the pair test in the large embedding, not a rotation of the narrow cylinder.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, untested as an exclusion test for proposed positive representations. For a claimed zero-free winding gas, form a finite incompatibility submatrix of intersecting sheets. A Rayleigh quotient above \(1/r\) refutes that radius before a convergence proof. A useful positive Wilson representation and a way to control all remaining sectors are missing. The inequality is group-blind.
