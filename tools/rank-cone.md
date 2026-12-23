---
name: Coordinate ranks surviving a double mapping cone
does: Detect countably many independent K-classes lost by an exact comparison using rank-one coordinates.
use_when: A crossed quotient kills projections with small diagonals while the crossed ideal sees only finite rank sequences of finite support.
kind: counterexample
field: Operator algebras
status: proved
checked: Codex checked the quotient distinction, disjoint supports and cone degree shift.
source: Hexagon 2612.05919v1 [Propositions 7.2 and 8.2, Theorem 9.1, pp. 9–11](https://hexagonmath.org/pdf/2612.05919v1#page=9)
found: 2026-12-22
---

## Statement

PROVED. Let $G$ be countable discrete and $I=\bigoplus_n c_0(G)\subseteq B\subseteq\prod_n c_0(G)$ with $B$ a separable translation-invariant C*-algebra (left translation, bounded product, norm-null sum). Write $q:B\to B/I$ and $M_r=M\rtimes_r G$. Suppose there are projections $p_k\in B_r$ with coordinate ranks $1_{J_k}(n)$ on $\ell^2G$ for disjoint infinite sets $J_k$ and whose regular conditional expectations lie in $I$. Set
$$C_f=\{(a,c):c\in C_0([0,1),\mathrm{codom}\,f),\ c(0)=f(a)\},\quad
j:I\to C_q,\quad a\mapsto(a,0),\quad F=C_j.$$
Then the first-cone classes $[(p_k,0)]$ map by suspension and inclusion to independent generators of a copy of $\bigoplus_k\mathbb Z$ in $K_1(F_r)$. For exact crossed-product functors between full and reduced, functorial on all equivariant homomorphisms, both crossed K-groups of $F$ vanish.

## Why it works

For a concrete supply place larger and larger finite connected bounded-degree expanders in $G$, with edge displacements in one finite set. Include in $B$ the edge indicators for each displacement, degree functions, vertex masks and their $J_k$ restrictions and translates. The coordinate Laplacian extended by identity outside the graph has a common isolated zero. Its zero projection has rank one and diagonal bounded by reciprocal order. Mask it by $J_k$.

CHECKED. Faithfulness of the quotient expectation gives $q_r(p_k)=0$. Yet classes from $K_0(I_r)$ have finitely supported rank sequences, so no nonzero finite combination of these projections comes from the ideal. Reduced crossing preserves these cones by lifting the initial value along a linear path and then lifting the suspension remainder. Exactness of the cone sequence puts the kernel of the suspension-inclusion map in the image of $j_{r,*}$. Evaluation would then contradict the ranks. For exact crossing the first cone modulo the ideal is a contractible path algebra, so the second cone is K-acyclic.

## Limits

The quotient $B_r/I_r$ still sees the ranks. It cannot be identified with $(B/I)_r$ here. I did not verify the two-generator construction. Theorem 9.1 extends the detector after tensoring using classes from the fixed algebra with nonzero underlying K-class.

## Tried on

- **Yang–Mills (2026-12-22)** ARGUED, diagnostic only. A rank-one projection onto a uniform vector on $n$ sites has diagonal $1/n$ and trace one. Any proposal to infer small total spectral weight from uniformly small local diagonals must pay the multiplicity first.
