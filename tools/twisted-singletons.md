---
name: Twisting the action across membership levels
does: Convert existence of a singleton graph into eventual agreement between two group actions.
use_when: Sets of fixed pairs are supported but their members move at arbitrarily late coordinates.
kind: logic
field: Set theory
status: proved
checked: Equivariance test and the single-flip obstruction by Codex (hand check)
source: https://hexagonmath.org/2612.09522v1 §§3–4, 6, graph transfer and singleton criterion
found: 2026-12-29
---

## Statement

PROVED. Work internally in a model $M$ of pure New Foundations with Counting (the singleton type shift preserves finite cardinals). Let a set group $G$ act on a set $D$, and let $K_n$ be decreasing subgroups indexed by the model's natural numbers, with a set-coded membership relation. Every point has some $K_n$ fixing it. Suppose an automorphism $\tau$ preserves each $K_n$ and a set bijection $E$ takes $D$ onto its subsets fixed **setwise** by some $K_n$, with $E(gy)=\tau(g)E(y)$.

Define $x\in_N y$ by $x\in E(y)$. For $A=E(a)$ the singleton map on $a$ has a set graph in $N$ iff the singleton map on $A$ has one in $M$ and for some $n$, $gx=\tau(g)x$ for all $g\in K_n$ and $x\in A$.

## Why it works

PROVED graph transfer. A homogeneous function graph descends exactly when it is an internal set with domain and action preserved at some common support. CHECKED. For $\sigma(x)=E^{-1}(\{x\})$, $g\sigma(x)=\sigma(\tau(g)x)$. Cancel the injection $\sigma$ against $\sigma(gx)$ after increasing support to cover the domain.

Take independent binary flips at positions $(m,k)$, with $K_n$ zero below $n$, and $\tau(g)(m,k)=g(m,\pi k)$ for a row permutation $\pi$. Pairs are fixed as sets. If $\pi k\ne k$, a single flip at $(n,k)$ witnesses failure on the union for every $n$. PROVED construction idea. Encode a supported subset by storing each translated membership test under a tag for the finite-length prefix of the flip, at every supporting length. The zero prefix decodes and storing members keeps the type level.

## Limits

An actual twisted extension bijection is a hypothesis here. Naive powerset coding in ordinary set theory does not supply one. I did not audit all stratified formulas, the ground-model construction or the conservation claims.

## Tried on

- Yang–Mills (2026-12-29), ARGUED. No use seen. The obstruction depends on typed comprehension and finite supports.
