---
name: Ordered triangle primitive for a graph Lie algebra
does: Lifts every invariant symmetric central form to a Leibniz two-cocycle by an explicit alternating correction.
use_when: Every bracket has its own basis vector and invariant three-forms are supported on triangles.
kind: algebraic
field: Leibniz and Lie cohomology
status: proved
checked: Codex checked the signs, nontriangle vanishing and a single triangle in the stated convention.
source: https://arxiv.org/pdf/2612.33761 §§3–4 pp. 6–10, Proposition 4.1 and Theorem 4.2
found: 2026-12-22
---

## Statement

PROVED — Over a field of characteristic different from two, order the vertices of a finite simple graph. The Lie algebra has basis \(v_i,e_{ij}\) for vertices and edges \(i<j\), bracket \([v_i,v_j]=e_{ij}\) on such edges and zero on nonedges, with edges central. Take a symmetric bilinear \(\psi\) valued in the center (adjoint coefficients) or scalars (trivial coefficients), satisfying \(\psi([x,y],z)=\psi(x,[y,z])\).

Define alternating \(\eta\) by \(\eta(e_{ij},v_k)=\psi(e_{ij},v_k)\) precisely for triangles \(i<j<k\), with all other independent entries zero. Then \(\psi-\eta\) is a Leibniz cocycle, providing a section of symmetrization with factor \(1/2\).

## Why it works

CHECKED — For central outputs the differential is \(dB(x,y,z)=B(x,[y,z])+B([x,z],y)-B([x,y],z)\). Thus \(d\psi=-\psi(x,[y,z])\) is alternating, and invariant forms vanish on edge pairs. On an ordered triangle only the last term of \(d\eta\) survives, with sign minus. On a missing edge, cyclic invariance moves that edge into the bracket and gives zero. This also explains why dividing a contribution equally among three edges would cause needless trouble in characteristic three.

## Limits

The splitting depends on the ordering. A shared central generator could activate other triples. I did not check the paper’s formal files or all graded dimensions.

## Tried on

- Yang–Mills (2026-12-22) — Failed for the local color algebra. In a cyclic basis of \(\mathfrak{su}(2)\), each scalar alternating two-form has zero differential on the basis triple because each bracket repeats the remaining argument. The invariant Cartan three-form is nonzero.
