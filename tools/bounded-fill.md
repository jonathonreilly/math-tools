---
name: Testing a filling in a nonproper thickening
does: Equates infinite filling radius defined by bounded-set finiteness with survival in coarse homology.
use_when: A manifold embeds in an infinite-dimensional normed space whose bounded neighborhoods need not be relatively compact.
kind: comparison
field: Coarse geometry
status: proved
checked: CHECKED by Codex the local finiteness issue, properness of the nerve realization and straight homotopy. Standard coarsening invariance is CITED.
source: https://arxiv.org/pdf/2612.41366 §2, Definition 2.10 p. 8, Proposition 2.17 pp. 11–12
found: 2026-12-26
---

## Statement

PROVED with a CITED converse, reconstructed below. Let \(V\) be a connected complete oriented Riemannian \(n\)-manifold of bounded geometry (uniform bounds on the size of separated sets in fixed-radius balls at each positive separation), with fundamental class over a unital commutative coefficient ring \(R\). Embed it isometrically by \(v\mapsto d(v,\cdot)-d(v_0,\cdot)\) in bounded functions with the sup norm. Write \(V_r\) for its open \(r\)-neighborhood. Use singular chains for which **every bounded set** meets only finitely many nonzero simplices, denoting homology by \(H^{mlf}\). Then
\[
 [V]\ne0\text{ in }H_n^{mlf}(V_r;R)\ \text{for all finite }r>0
 \quad\Longleftrightarrow\quad
 c_V[V]\ne0\text{ in }HX_n(V;R).
\]
Here \(HX\) is the direct limit of locally finite homology of nerves of uniformly bounded, bounded-set locally finite covers with Lebesgue numbers tending to infinity. The coarsening map \(c\) uses partitions of unity.

## Why it works

CHECKED. A separated net on \(V\) gives covers of \(V_r\) by balls of radius much larger than \(r+1\) centered on the net. Only finitely many meet any bounded set. The nerve maps take admissible chains to locally finite ones. Inclusion \(V\to V_r\) is a coarse equivalence since all extra points lie within bounded distance. Naturality and coarse invariance (CITED) carry any filling to a vanishing coarse class.

Conversely zero in the direct limit means zero already at some nerve. Pick a point of each nonempty cover element of diameter at most \(D\) in \(V\), and extend vertex images affinely. On any simplex a common intersection point lies within \(D\) of all chosen points and therefore of their convex hull. The image is inside \(V_{D+1}\). If a simplex image meets a bounded set then its common point is bounded as well. Only finitely many cover elements can occur there. This pushes locally finite fillings to metrically locally finite fillings. The composite moves each original point by at most \(D\), so the straight homotopy has the same properness.

## Limits

Ordinary compact-set finiteness is weaker in a nonproper target. An infinite orthonormal sequence of point simplices in a Hilbert ball is compact-set locally finite but all meet one bounded ball.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED no direct use. Bounded-set finiteness of chains cannot control the density of low-energy states in a growing Hilbert space.
