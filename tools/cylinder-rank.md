---
name: Rank comparison by merging cylinder intersections
does: Orders all truncated multiplicities and summed local ranks from inclusion of two intersection graphs.
use_when: Supports stay fixed but coordinate letters may move and simultaneous collisions are hard to track.
kind: comparison
field: Combinatorics
status: proved
checked: Codex checked the interpolation on free coordinates, specialization direction and weighted extension.
source: https://github.com/jrusakie/erdos-278/blob/b1e5f295b2edd01eaf8421de78656d57e7e7c606/278.pdf pp. 4–5, Theorem 4 and Corollary 5
found: 2026-12-26
---

## Statement

**PROVED** In a finite product \(\Omega=\prod_j D_j\), cylinders \(C_i(a)\) specify one letter \(a_{ij}\) at each coordinate of a fixed support \(S_i\), with the rest free. Suppose every intersecting pair still intersects after replacing \(a\) by \(b\). For rational vectors \(u_i\) of common finite dimension, the sum over \(x\in\Omega\) of the rank of \(\{u_i:x\in C_i(a)\}\) is at least the corresponding sum for \(b\). In particular if \(m_a(x)\) counts memberships then \(\sum_x\min(h,m_a(x))\ge\sum_x\min(h,m_b(x))\) for every integer \(h\ge1\). Thus \(m_b\) majorizes \(m_a\).

## Why it works

**CHECKED** Over \(\mathbb Q(t)\) replace each fixed basis vector by \(v_{ij}=(1-t)e_{a_{ij}}+te_{b_{ij}}\). Map a basis word \(e_x\) to the tensor using these factors where any cylinder containing \(x\) fixes the coordinate, retaining \(e_{x_j}\) elsewhere. All applicable choices agree at both endpoints. At zero this matrix is identity, hence generically invertible. The image of each cylinder span equals its moving product subspace by containment and equal dimension. Tensor these spaces with their respective \(u_i\) and add. Generic dimension equals the old summed rank by the word decomposition. Specialization at one can only lower rank. Vandermonde vectors give the truncations.

**CHECKED extension** Duplicate index \(i\) an integer number of times to treat nonnegative integer weights, then scale and take limits for real weights and real caps. Pair inclusion survives duplication. In particular the sum of any concave function of weighted load increases on going from \(b\) to \(a\), by piecewise linear interpolation on the finite range.

## Limits

Uniform counting measure and unchanged supports are essential. For one cylinder on a biased bit, changing its letter alone can change its probability in either direction. I did not replay the separate integral Lean proof for unions.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED test a discretized positive expansion by fixing the link support of every local pattern and checking pair inclusion under replica gluing. Failed for the naive comparison. A boundary pattern uses a different copy of a link after gluing, so its support changes. Counting both copies as fixed would require splitting the free letter and rechecking pair inclusion.
- Erdős 278 (2026-12-26) — PROVED comparison of attainable residue patterns after the prime-digit decomposition.
