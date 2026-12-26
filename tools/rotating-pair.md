---
name: Removing two constraints with a common rotating direction
does: Determine when a phase-independent linear functional annihilates the full space from its restrictions to rotating slices.
use_when: Two planar difference vectors must lie on the same line after a fixed rotation.
kind: rigidity
field: Geometric graph theory
status: proved
checked: CHECKED by parametrizing the slices and computing their span, including the exceptional case.
source: https://hexagonmath.org/2612.08257v1 Anchors section, removal of a path component and locality
found: 2026-12-26
---

## Statement

PROVED linear step. Let $L:K\to\mathbb R^2\oplus\mathbb R^2$ be linear on a finite-dimensional real space. Its image $D$ is either all of $\mathbb R^4$ or a hyperplane $a\cdot x+b\cdot y=0$ with $a,b$ independent. A fixed linear functional on $K$ vanishing on $L^{-1}(\mathbb R w\times\mathbb R w)$ for almost every unit direction $w$ vanishes on $K$.

## Why it works

CHECKED. Every slice contains the kernel, so descend to $D$. Full image needs only two distinct unoriented lines. For a hyperplane each generic slice contains $((b\cdot w)w,-(a\cdot w)w)$. Matrices $ww^t$ from any full-measure set span the three-dimensional symmetric matrices, since a quadratic form vanishing there vanishes everywhere. The map $S\mapsto(Sb,-Sa)$ is injective and lands in $D$. Thus the slices span $D$. The paper rotates one terminal difference back through a fixed angle before applying this removal argument.

## Limits

When $a=b\ne0$ generic slices force $y=-x$, stronger than the hyperplane condition. A functional depending on $w$ cannot be removed this way. The graph proof excludes exceptional supports with degree counts, forbidden configurations and phase choices. I did not check the complete classification or the long path construction.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED no direct use. Linear annihilation under varying phases does not give quantitative decay.
- Faithful unit-distance representations (2026-12-26) — PROVED use in the source. In larger degrees test the image codimension before attempting to strip a component.
