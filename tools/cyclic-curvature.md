---
name: Cyclic deletion and Pfaffian trace detection
does: Recover a fixed weight at arbitrarily high even degrees from deletion-compatible twisted lists.
use_when: Deleting any vertex preserves the path sums and the twist is visible only on a closing edge.
kind: algebraic
field: Cyclic homology and group algebras
status: proved
checked: Codex checked the rotation recurrence, lift cancellation, orientation reversal and simplex normalization.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Bass-trace-conjecture-for-complex-group-rings-September-24-2026/The-Bass-trace-conjecture-for-complex-group-rings-September-24-2026.pdf §§7–8, path identities and detector and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-l1-Bass-Conjecture-for-Discrete-Groups-October-5-2026/l1-bass-conjecture.pdf §3, trace as a curvature average
found: 2026-12-28
---

## Statement

**PROVED** for the papers' idempotent lists. The following states the common hypotheses for using the identities independently. Take lists of \(k+1\) lifts in a set with bijection \(g\), modulo a simultaneous symmetry commuting with \(g\). Give their orbits complex weights \(v_{k+1}\) of common total \(\lambda\), invariant under \((h_0,\ldots,h_k)\mapsto(h_1,\ldots,h_k,gh_0)\). Assume each deletion pushes weights forward to \(v_k\). Use finite sums or absolute convergence of all sums and face integrals below.

1. For a symmetry-invariant antisymmetric scalar \(\beta\) with \(\beta(g^a x,g^b y)=\beta(x,y)+b-a\) for all integers \(a,b\), put \(p_m=\operatorname{Pf}[\beta(h_i,h_j)]\) on \(2m\) entries. On \(2m+1\) entries its alternating one-deletion sum descends to a cocycle on vertices modulo \(g\), of weighted value \(2^{-m}\lambda\).
2. Alternatively take times \(t_0\le\cdots\le t_k\le t_0+1=t_{k+1}\) through \(k=2m\), \(m\ge1\). Use a smooth one-form \(\alpha\) up to the faces, invariant under the symmetries, translation of time and twisted rotation (move the first time to the end plus one). Require \(\alpha(\sum_i\partial_{t_i})=1\) and tangential agreement with deletion of \(h_i,t_i\) at \(t_{i+1}=t_i\). Then
\[
 \sum_h v_{2m+1}(h)\,\mathbb E\operatorname{Pf}(d\alpha_h)=(-1)^m\lambda ,
\]
where the curvature matrix is in increasing coordinates on \(t_0=0\) and expectation is uniform probability on the ordered simplex.

## Why it works

**CHECKED.** Ordinary rotation negates the even Pfaffian. The twist adds one to the last column above the diagonal, giving alternating two-deletion minors with signs summing to one. Therefore \(2v_{2m}(p_m)=v_{2m-2}(p_{m-1})\) with initial value \(\lambda\). The extra deletion preserves this value. In exterior notation the detector is the top coefficient of \(u\wedge B^m/m!\), with \(u=\sum_i e_i\) and \(B=\sum_{i<j}\beta_{ij}e_i\wedge e_j\). Changing lifts adds \(u\wedge v\) to \(B\), which drops out. Double deletion cancels.

For the smooth version compare with \(\alpha_0=\sum_i(t_{i+1}-t_i)dt_i\). The difference of curvature powers is the differential of
\((\alpha-\alpha_0)\wedge\sum_{j=0}^{m-1}(d\alpha)^j(d\alpha_0)^{m-1-j}\).
This form descends through translation. Stokes and deletion reduce each weighted face to an integral negated by rotating its \(2m\) gaps. On the canonical section adjacent pairs have coefficient \(-1\) and only one perfect matching remains. The simplex density is \((2m)!\) and the curvature power carries \(m!\).

## Limits

For the group application list weights are traces of cyclic products of coefficients along \(h_i^{-1}h_{i+1}\) with final vertex \(gh_0\), modulo the centralizer of \(g\). Convolution idempotency gives deletion. The first identity needs an infinite-order lift coordinate. The second needs compatible forms with quantitative bounds to prove vanishing. Those bounds are separate. I did not verify the entire geometric construction.

## Tried on

- **Yang–Mills (2026-12-28), failed for repeated equal-time transfer.** Deleting a slice squares \(T\). Even after top normalization a mode of eigenvalue \(0<q<1\) changes to \(q^2\). Adding times via a semigroup preserves a different, time-dependent weight and does not justify the displayed fixed-weight formula.
