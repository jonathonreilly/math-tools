---
name: Subexponential lists of adaptive empirical partitions
does: Compress configurations into bounded-bin classes controlling smoothed residuals and tests chosen after seeing the bins.
use_when: A stochastic interaction has vanishing largest entry but may have many nearly invariant modes.
kind: multiscale
field: Spin glasses
status: proved
checked: CHECKED by Codex by a rank bound, projection energy increment and bin count
source: https://hexagonmath.org/2612.07021v1 §4, proof of affine bound at the initial point, and §6, small cuts
found: 2026-12-26
---

## Statement

PROVED. For fixed finite alphabet \(E\), write \(e_x\) for the one-hot vector of a coloring of \(n\) sites. Let a fixed finite collection of symmetric stochastic matrices \(S\) have common maximum entry bound \(b_n\to0\). Fix \(0<\eta<1,\ M\ge1\), a prescribed partition with bounded bin count and any list of \(\exp(o(n))\) site labelings \(q\) over a fixed finite alphabet. There is a deterministic list of \(\exp(o(n))\) refining partitions with uniformly bounded bin count. For every coloring some partition with bin projection \(\Pi\) and \(\nu=\Pi e\) satisfies
\[
 \max_{S,a}\|S(e^a-\nu^a)\|_{2,n}\le\eta,\qquad
 |(e-\nu,h)_n|\le\eta/4
\]
for every listed \(q\) and every vector \(h_x\in[-M,0]^E\) depending only on the bin and \(q_x\). The inner product averages sitewise dot products, and the norm is its square root.

## Why it works

CHECKED. Since \(\|S\|_F^2\le nb_n\), truncating singular values below a fixed \(\rho/4\) leaves rank \(O_\rho(nb_n)\). Its image of the normalized unit ball has a net of logarithmic size \(O_\rho(nb_n)\) by volume packing. Use representatives from \(S[-1,1]^n\) and round coordinates to get finite-valued tests with error \(\rho<\eta^2/2\). For \(d=e^a-\nu^a\), a failure \(\|Sd\|_{2,n}>\eta\) yields \((d,S(Sd))_n>\eta^2\), hence correlation above \(\eta^2/2\) with a listed test. Split by that test or by the offending \(q\). Either failure raises \(\|\Pi e\|_{2,n}^2\le1\) by at least \(\min(\eta^2/2,\eta/4)^2/(|E|M^2)\) by orthogonal projection. Only the list index is recorded at each split. Recording final bin counts costs a polynomial factor.

## Limits

ARGUED. A fixed-degree graph has \(b_n\) bounded away from zero. Subexponential cost is suitable for pressure per site, too large for an order-one excess. I did not verify the cascade interpolation or identification of the limiting array.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. Direct application fails on a fixed-dimensional nearest-neighbor lattice for both reasons above.
- Finite-dimensional Edwards–Anderson order (2026-12-26) — the paper takes growing degree. Fixed-dimensional use would need an independently justified diffuse effective interaction.
