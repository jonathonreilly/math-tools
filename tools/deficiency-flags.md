---
name: Counting balanced matrix tuples by flags of deficient subspaces
does: Counts tuples satisfying every subspace dimension test without enumerating intersections of bad events.
use_when: Violations form a partially ordered family and the defect is supermodular.
kind: counting
field: Quiver representations
status: proved
checked: CHECKED by Codex by a maximal-defect contraction and by counting extensions of two flags. The geometric index recursion and local signs were not verified.
source: https://arxiv.org/pdf/2612.41451 §6, PDF pp. 22–24, (6.6), (6.8), (6.10)–(6.12)
found: 2026-12-26
---

## Statement

PROVED at the finite counting step. Over \(\mathbb F_Q\), for positive \(n,s\), count ordered \(n\times n\) matrix tuples \(T_1,\ldots,T_s\) with \(\dim T(U)\ge\dim U\) for every subspace, where \(T(U)=\sum_i T_i U\). Sum over lengths \(l\ge0\), \(0=a_0<a_1<\cdots<a_l\le n\), \(0=b_0\le b_1\le\cdots\le b_l\), \(b_i<a_i\) for \(i>0\). With \(d_i=a_i-a_{i-1},\, h_i=b_i-b_{i-1}\), the count is
\[
 \sum (-1)^l Q^{sn(n-a_l)}
 \prod_{i=1}^l\left( {n-a_{i-1}\brack d_i}_Q
 {n-b_{i-1}\brack h_i}_Q Q^{s d_i b_{i-1}}
 \prod_{j=0}^{h_i-1}(Q^{s d_i}-Q^j)\right),
\]
where each inner product over \(j\) belongs to step \(i\) and \({m\brack d}_Q\) counts \(d\)-planes in \(\mathbb F_Q^m\). The empty term is \(Q^{sn^2}\).

## Why it works

CHECKED. For one tuple, \(f(U)=\dim U-\dim T(U)\) is supermodular because \(T\) preserves sums and sends intersections inside intersections. For a positive maximizer \(W\), \(f(U+W)\ge f(U)+f(W)-f(U\cap W)\ge f(U)\). Thus on positive-defect subspaces the order map \(U\mapsto U+W\) is above both the identity and the constant \(W\). Their nerves are homotopic, so the nonempty bad poset has Euler characteristic one. The alternating sum including the empty flag counts only good tuples.

Choose both flags with Gaussian binomials, allowing the image flag to repeat. On \(d_i\) new basis vectors the \(s d_i\) images must span a prescribed \(h_i\)-dimensional quotient. Count independent rows there and lift arbitrarily into the previous image. All remaining columns are free.

## Limits

CHECKED. Even strict expansion on nonzero proper subspaces need not give any invertible linear combination. For \(n=s=3\), use the three matrices of the map \(v\mapsto x\times v\) linear in \(x\). For fixed nonzero \(v\) the image is the plane annihilating \(v\) under the dot pairing. Two independent vectors give distinct planes spanning everything. Yet the matrix kills \(x\) for each \(x\). The paper excludes such generic kernels separately before computing physical indices. The flag count alone cannot justify a signed count on a singular moduli space.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED failed as a sufficient test. A fixed-subspace expansion argument for channel matrices can miss a null direction depending on the holonomy. The alternating three-dimensional example already has the SU(2) adjoint bracket shape. Test pointwise kernels before using averaged expansion to claim coercivity.
