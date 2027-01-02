---
name: Commutator contraction with summable loss of patch radius
does: Force two small local isometries about different centres to commute on the entire ambient space.
use_when: Word length grows exponentially while displacement can shrink at every commutator.
kind: rigidity
field: Delone sets and discrete groups
status: proved
checked: Codex checked the affine product, the reserve in both word directions and the finite-order descent.
source: https://hexagonmath.org/2612.09421v1 § Separation of the local groups, geometry.tex lines 1–103
found: 2026-12-29
---

## Statement

**PROVED.** Let \(X\subset\mathbb R^d\) be uniformly discrete with covering radius at most R>0. Write \(C_x(t)=X\cap\overline B(x,t)\) and \(S_x(t)\) for ambient Euclidean isometries fixing x and preserving this patch setwise. Let \(J\ge1,\ L=16(J+1)R\) and \(x,y\in X\) satisfy \(|x-y|\le4JR\). If \(g\in S_x(L), h\in S_y(L)\) have linear parts within 1/8 of identity in operator norm, then gh=hg.

## Why it works

**CHECKED.** Move x to zero. Write \(g=(A,0), h_i=(B_i,b_i), h_0=h,\ h_{i+1}=[g,h_i]\) with group commutator. Then
\[
 \|B_{i+1}-I\|\le2\|A-I\|\|B_i-I\|,\quad b_{i+1}=(A-B_{i+1})b_i .
\]
Both errors shrink by at least a factor four and \(|b_0|\le JR/2\). To keep both words valid on sites, start at radius L−4JR and lose at most \(2|b_i|\) per step. The remaining radius exceeds 2R. Eventually uniform separation forces pointwise fixation there. This patch spans since otherwise a slightly displaced covering ball normal to the hyperplane would find a site just beyond 2R, contradicting local finiteness.

If \(D=[g,h_i]\) commutes with g then \([g^n,h_i]=D^n\). The finite spanning patch gives g finite order N. Thus \(D^N=I\), while every linear part of \(D^n\) is within 1/4 of identity by commuting \(A^n\) past \(B_i-I\). The N displacements of any point sum to zero yet all are within a quarter of the first displacement from that vector. Hence D is identity. Descend from the identity iterate.

## Limits

A bound on rotations alone does not bound translations without the nearby fixed centres. I did not reprove the separate primitive finite-group chain theorem used for the paper's linear radius.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED · Failed for continuous SU(2) link values. Arbitrarily small noncommuting rotations exist. Discreteness and the finite-order descent are essential here.
