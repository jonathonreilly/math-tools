---
name: Trace comparison on maximal positive subspaces
does: Control a perturbed invariant plane by an unperturbed trace even for imaginary spectral parameters.
use_when: The spectral equation has an indefinite conserved form and a positive perturbation.
kind: bound
field: Spectral stability of shocks
status: proved
checked: CHECKED via the singular graph directions and completion of a vector square
source: https://hexagonmath.org/2612.05829v1 §5.1 Lemma 5.1 p. 36 and §5.7 Cor. 5.2 pp. 41–43
found: 2026-12-22
---

## Statement

PROVED. Let $J$ be invertible Hermitian of positive index $r$ in finite dimensions. Let $M=B^*B\ge0$, $D\ge0$ Hermitian, $\Re\zeta\ge0$, $\zeta\ne0$ (for $\Re\zeta=0$ any Hermitian $D$ suffices). Let $S_0,S$ be $r$-dimensional strictly $J$-positive subspaces with $D(S_0^{\perp_J},S_0)=0$ and $J^{-1}(D+\zeta M)S\subset S$. Choose bases $T_0,T$ with $T_j^*JT_j=I$. For every orthogonal output projection $P$,
$$2\|PBT\|_F\le\|PBT_0\|_F+\|BT_0\|_F.$$
In particular $\operatorname{tr}(T^*MT)\le\operatorname{tr}(T_0^*MT_0)$.

## Why it works

Write $S$ as a graph over $S_0$, with norms from $J,-J$ on the two summands. A singular pair of unit vectors $u,v$ gives $w=u+sv\in S$, $y=v+su\perp_J S$, $s<1$. Put $c=\sqrt{1-s^2}$. The pencil gives $\Re M(y,w)=-s\Re(1/\zeta)(D[u]+D[v])$. Since $sy=w-c^2u$, this implies $\|2Bw/c-cBu\|\le c\|Bu\|$. Use equality at $s=0$. Project and sum by the Euclidean triangle inequality over columns. The $w/c$ form a normalized basis.

## Limits

The largest eigenvalue alone can increase (§5.7). A trace bound may also grow with dimension. The paper presents its full shock theorem as a candidate proof. Its parameter certificates and continuation were not replayed.

## Tried on

- Yang–Mills (2026-12-22). ARGUED. Untested. Apply only if a reflected boundary equation produces this pencil. Reject immediately if both halves carry the same positive metric and the only maximal plane is the entire space, or if the reference trace diverges in the cutoff.
