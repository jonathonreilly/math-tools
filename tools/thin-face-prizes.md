---
name: From thin forests to thin trees with exact marginals
does: Combine two approximate roundings on every face to preserve arbitrary signed costs and hence all edge marginals.
use_when: All cuts must be controlled simultaneously but a rounding theorem loses a factor on costs.
kind: construction
field: Combinatorial optimization
status: proved
checked: Dual signs, augmentation and convex separation by Codex
source: https://hexagonmath.org/2612.07877v1 §1, Approach and From exact cost preservation to exact marginals, §§2–3
found: 2026-12-26
---

## Statement

PROVED. For a finite connected undirected graph let $Q$ be the spanning tree polytope and $x\in Q$. There is an absolute $C$ and a distribution on at most $\max(1,|E|)$ trees in the minimal face of $x$, with edge probabilities $x_e$ and every tree crossing every cut at most $C$ times its $x$-mass.

The reduction needs for **each** $z\in Q$ a tree in its minimal face with cut factor $C_f$ relative to $z$, and for any $p\ge0$ a forest extendible in that face with prize at least $p\cdot z/2$ and cut factor $C_p$. Then $C=2(C_f+C_p)$ suffices.

## Why it works

Minimize signed $c\cdot z$ in the face of $x$ with cut matrix $A$ and $Az\le2Ax$. For an optimum $z$ and dual multipliers $\lambda\ge0$, put $p=A^t\lambda$. The objective $c+p$ is constant at its minimum on the face of $z$. CHECKED. Complementary slackness gives $p\cdot z=2p\cdot x$. Extend the prize forest using edges of the thin tree by basis augmentation in the face matroid. Nonnegative prizes give $p(T)\ge p\cdot x$, hence $c(T)\le c\cdot x$. Cut loads add. Separation for all signed $c$ now puts $x$ in the convex hull of such trees. Fixed cardinality saves one point in Carathéodory's bound.

The paper packs quotient trees for the face step. For prizes order endpoints by first visit on an auxiliary thin tree. A cut string changes at most twice its tree load, so an additive error per change is affordable in repeated halving.

## Limits

The same tree must control every cut. A cheap tree outside the specified face cannot in general complete the forest. CITED matroid facts and prior thin rounding. I checked the reduction, not the long packing and deterministic polynomial-time proofs.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. Untested for gauge fixing. Cut control does not bound fundamental loop lengths. A cycle graph with a uniformly deleted edge already forces a detour of order its size despite exact marginals and bounded cut factor.
- Goddyn's thin tree problem (2026-12-26) · ARGUED. A distribution from many edge-disjoint trees gives small marginal weights. Check edge connectivity before converting the relative factor to an absolute fraction.
