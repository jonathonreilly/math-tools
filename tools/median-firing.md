---
name: Greatest normalized firing potential from a cut threshold
does: Turn a large burn from some empty site of every low-budget configuration into a gonality lower bound.
use_when: Integer superlevel sets avoid intermediate sizes and feasible potentials are closed under maximum.
kind: local-to-global
field: Divisor theory on graphs
status: proved
checked: Codex checked max closure, boundedness and the sign of the Laplacian at the barrier by hand.
source: https://hexagonmath.org/2612.07542v1 §2, proof of Theorem 1, p. 3, adapting the cited hypercube paper
found: 2026-12-27
---

## Statement

**PROVED** for grids. **CHECKED** Let G be a finite connected simple graph on N vertices and b>0. Assume every cut of size < b has one side of size < N/4. For every nonnegative integer configuration c of total < b assume some q with c(q)=0 burns at least N/2 vertices under the rule that q starts and vertices join when their burned-neighbour count exceeds c(v). Then divisorial gonality is ≥ b. Here positive rank means that for every vertex q some integer f has D−Δf ≥ 0 and (D−Δf)(q) ≥ 1, with Δf(v)=Σ_{w∼v}(f(v)−f(w)). Gonality is the minimum total of such a divisor D.

## Why it works

**CHECKED** Replace D by an effective equivalent representative. Suppose deg D<b. On every upper level of feasible f, summing Δf pays at least one per boundary edge and at most deg D. Normalize by an integer median, so each strict sign set has size <N/4. Feasible potentials are closed under pointwise max because at a maximizing branch the Laplacian can only decrease. The positive union has size <N/2 and the negative intersection is small, hence the maximum is again median normalized. Each edge jump is at most deg D by the same cut calculation. Connectedness and a zero value bound the normalized integer family, which thus has a greatest member F.

Put c=D−ΔF. If c(q)=0, choose normalized g reaching q. For v outside U={g<F}, (D−Δg)(v)=c(v)+Δ(F−g)(v)≤c(v)−#neighbours in U. Hence q∈U and the burn stays in U. But U is contained in the negative set of g union the positive set of F, of size <N/2.

## Limits

**PROVED** For grids take b=N/L and use the balanced split. Firing successive prefixes moves one occupied layer across the grid, giving equality. **ARGUED** Integer jumps and median normalization are essential. I did not replay the cited hypercube or grid Lean proofs.

## Tried on

- Yang–Mills (2026-12-27) — ARGUED, no direct use. A pointwise maximum has no corresponding monotone operation on SU(2) link configurations.
