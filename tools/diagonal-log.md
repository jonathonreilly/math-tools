---
name: Trace tests on the logarithm of a deformed diagonal
does: Bound the number of missing algebra generators by the dimension of a nilradical.
use_when: A perfect pairing gives a diagonal tensor and a deformation supplies multiplication traces even at multiple roots.
kind: algebraic
field: Quantum cohomology and finite algebras
status: proved
checked: CHECKED by Codex for the abstract trace-to-radical argument and dimension bound. The geometric trace identity is an input.
source: https://arxiv.org/pdf/2612.40929v1 §19 Theorem 19.1 and Corollary 19.2, pp. 204–205
found: 2026-12-26
---

## Statement

PROVED mechanism, CHECKED algebraic version. Let $V=\bigoplus_{i=0}^p V_i$ be a finite-dimensional commutative graded complex algebra, $V_0=\mathbb C1$, with a nondegenerate Frobenius pairing $\langle u,v\rangle=\int uv$ of complementary degrees. Let $A$ be a commutative unital complex algebra on the same vector space, with possibly different multiplication $\star$. Suppose the element $P$ dual to the degree-zero basis vector is invertible in $A$. Let $W$ be a graded quotient of $V$ retaining degree zero. Take a homogeneous basis $v_a$ starting with $1$ and its pairing-dual $v^a$. In $W\otimes A$ put
\[
 S=\sum_a \bar v_a\otimes(v^a\star P^{-1}),\qquad
 \log S=\sum_{i>0}L_i,\quad L_i\in W_i\otimes A.
\]
Let $D_i\subset W_i$ be linear subspaces. Suppose for every $f\in A$ the second-factor functional $x\mapsto\operatorname{Tr}(M_f M_x)$ sends $L_i$ into $D_i$, where $M_x$ is multiplication in $A$. For the ideal $J=(D_i:i>0)$,
\[
 \dim (W/J)_{>0}\le\dim\operatorname{Nil}(A).
\]
In particular if $A$ is reduced, the $D_i$ generate $W$ as a unital algebra. Lifting them and adjoining generators of the quotient kernel recovers $V$.

## Why it works

CHECKED. The logarithm terminates since $S-1$ has positive first degree. In each local factor of $A$, multiplication has trace equal to the factor length times the residue character, by triangularizing along powers of its maximal ideal. Take $f$ equal to each local idempotent in turn. Hence at every character the logarithm vanishes modulo $J$, so $S$ becomes one there. Every functional on $W/J$ annihilating one consequently contracts $S$ to an element of the intersection of all character kernels, the nilradical. This map on functionals is injective by the perfect pairing and invertibility of $P$. Count dimensions. If the quotient has no positive weights, generation follows by induction on degree.

PROVED in the source. Opposite first-order changes at the two endpoints give a commutator plus terms of the form $KS+SK$. Right multiplication by $S^{-1}M_f$ and cyclic trace erase the commutator when its fixed operator commutes with $S,M_f$. The two remaining terms give twice $\operatorname{Tr}(M_fK)$. Grading converts the other side into a logarithmic derivative, supplying the trace tests.

## Limits

All tests $f$ matter unless a smaller family separates the local factors linearly. A single trace may cancel between points. For $A=\mathbb C[t]/(t^2)$ even all regular traces miss $t$. The paper’s specialized quantum multiplication, section identity, and exclusion of nilpotents are not verified here.

## Tried on

- Yang–Mills (2026-12-26). ARGUED, no direct use. There is no finite graded diagonal of this type identified for the Wilson transfer operator. Testing only the partition function would also omit the block-separating multipliers.

- Campana–Peternell conjecture (2026-12-26). This is part of the proposed proof in the source. A check of the nonreduced case must control the invisible subspace by arguments beyond regular traces.
