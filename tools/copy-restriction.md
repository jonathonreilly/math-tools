---
name: Counting global high modes by all local projections
does: Bounds spectral multiplicity through overlapping local spaces even when the disjoint domains used for the energy estimate break symmetry.
use_when: Local upper bands are small in total and each overlap can be paid for by projection diagonals.
kind: counting
field: Operator algebras on graphs
status: proved
checked: CHECKED by Codex for the incidence loss, kernel argument and obstruction to rank compression below. The graphical realization and its trace not checked.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Torsion-Free-Counterexample-to-the-Kadison-Kaplansky-Projection-Conjecture-September-23-2026/paper.pdf §10, total loss, bounded restriction and injection into the small complement | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Torsion-Free-Counterexample-to-Reduced-Baum-Connes-Injectivity-September-23-2026/paper.pdf §8, trimming and synthesis
found: 2026-12-28
---

## Statement

PROVED in the geometric application. Here is the abstract estimate. Let \(H=\ell^2(X;\mathbb C^n)\) on a countable set. For countably many finite or countable copies \(Q\subset X\) take local projections \(E_Q\), self-adjoint local \(T_Q\) with uniformly bounded norms, and pairwise disjoint \(D_Q\subset Q\) with finite \(I_Q=Q\setminus D_Q\). Suppose
\[
 T_Q\le bI+c E_Q,\quad b,c\ge0,\qquad
 \|T-\bigoplus_Q 1_{D_Q}T_Q1_{D_Q}\|\le f,
\]
where \(T=T^*\) on \(H\) and the sum is zero on unassigned sites. Put
\[
 S=\sup_{x\in X}\sum_{Q:x\in I_Q}|I_Q|\ \|E_Q(x,x)\|<\infty.
\]
Then \(A\xi=(E_Q(\xi|_Q))_Q\) has norm at most \(1+\sqrt S\) and is injective on \(\operatorname{ran}1_{(b+cS+f,\infty)}(T)\). The rank of this projection is at most \(\sum_Q\operatorname{rank}E_Q\). For equivariant \(A,T\) between Hilbert group modules the analogous dimension bound uses the equivariant dimension of the target \(\bigoplus_Q\operatorname{ran}E_Q\), with the action permuting copies. The \(D_Q\) need not be equivariant.

## Why it works

CHECKED. The squared norm sent from site \(x\) to copy \(Q\) is bounded by \(\|E_Q(x,x)\|\|\xi(x)\|^2\). Cauchy–Schwarz on the lost set costs \(|I_Q|\). Sum in the opposite order to bound all lost restrictions by \(S\|\xi\|^2\). The retained pieces cost at most \(\|\xi\|^2\). On \(\ker A\) each retained projection is the negative of its lost part. Thus \(\langle T\xi,\xi\rangle\le(b+cS+f)\|\xi\|^2\). Strictly higher spectral vectors cannot lie there. The polar decomposition of the restricted map gives the dimension comparison even without closed image.

In the source the unused matrix adjacency is a forest of degree at most \(d\) with block norms at most \(w\). Root each tree, send from parent to children and add the adjoint. This gives \(f\le2w\sqrt d\). Layer weights pay the cut sizes. Only the map on *all* copies enters the trace comparison.

## Limits

A count requires the target size independently. For a nonempty band a reverse trial is also needed. Small individual diagonals do not control unbounded incidence. Equality at the threshold is excluded from the conclusion.

**CHECKED obstruction derived here.** Write \(A=B+L\) for the retained and lost maps, \(Y=\bigoplus_Q\operatorname{ran}E_Q\). If \(\|A-F\|\le\epsilon\) for a rank-\(n\) map \(F\), on \(\ker F\) the retained map has norm at most \(\epsilon+\sqrt S\). Thus
\[
 b+f+c(\epsilon+\sqrt S)^2\le t
 \quad\Longrightarrow\quad \operatorname{rank}1_{(t,\infty)}(T)\le n .
\]
But when \(\sup\operatorname{spec}T>2t\) this certificate forces \(\dim Y\le n\) already. Indeed if \(n<\dim Y\), take a unit \(v\in\ker F^*\) in \(Y\). Disjoint retention gives \(BB^*=\bigoplus_Q E_Q 1_{D_Q}E_Q\) on \(Y\). Each diagonal loss \(E_Q 1_{I_Q} E_Q\) has norm at most \(S\) by the lost-map bound. Therefore
\[
 1-S\le\|B^*v\|^2\le(\epsilon+\sqrt S)^2 .
\]
The last square also dominates \(S\), so it is at least \(1/2\). Now \(\sup\operatorname{spec}T\le b+f+c\le2t\), a contradiction. This rules out compressing the whole restriction map in operator norm at a small threshold. It leaves room to restrict the input first.

## Tried on

- SU(2) Yang–Mills (2026-12-28) — CHECKED failure for compressing many full copies to one at the [first transfer threshold](gauge-trace-stop.md). ARGUED, open after keeping a global direction separately. Count the residual with gauge-invariant coarse data, measuring the projection of lost boundary data and the operator outside the disjoint domains. Reject if \(b+cS+f\) exceeds the threshold or the allowed ranks are exhausted. A one-threshold estimate misses the heat tail.
