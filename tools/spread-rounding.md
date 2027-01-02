---
name: Fractional matching rounding with joint inclusion control
does: Round a sparse fractional packing while bounding the chance of every prescribed collection of edges.
use_when: An almost-perfect matching is useful only if later forbidden patterns stay unlikely.
kind: construction
field: Probabilistic combinatorics
status: proved
checked: Codex checked the conditional variance split and adaptive-round product estimate.
source: https://hexagonmath.org/2612.09437v1 §3 rounding lemma, part2.tex lines 42–77
found: 2026-12-29
---

## Statement

**PROVED.** For fixed integer k≥1 and \(0<\delta<1\) there is \(C=C(k,\delta)\). Let a finite multihypergraph on V have edge sizes 1 through k and weights \(w_e\ge0\). Vertex loads are at most one. Each edge weight and each sum over edges containing a given distinct pair are at most \(0\le\lambda\le1\). There exists a random matching M with
\[
 \mathbb E|M|\ge(1-\delta)\sum_e w_e-C\sqrt{\lambda}|V|,\qquad
 \Pr(e_1,\ldots,e_l\in M)\le\prod_{i=1}^l Cw_{e_i}
\]
for all distinct indexed edges.

## Why it works

Mark independently with probability \(tw_e\), accept isolated marks and delete all touched vertices. Thin survivors independently to common survival s=1−t. Rescale surviving weights by \(s^{1-|e|}\) and trim overloads.

**CHECKED.** For ≤2k vertices, marks shared by two cost \(O_k(\lambda)\) in probability. Removing these gives independent survival decisions with marginals within that error of s. Conditional on survival at v, pairs meeting only there consequently contribute \(O_k(\lambda)\) variance for fixed small t. For each e through v the total weight sharing an additional vertex or equal to e is ≤ kλ. Thus expected trimming costs \(O(\sqrt\lambda)|V|\) per round. Choose t small and J fixed large so \((1-kt)(1-s^J)\ge1-\delta\). Growth over J rounds is bounded. Sum over \(J^l\) assignments of marks to rounds, conditioning from last to first.

## Limits

C can grow with k or as δ decreases. This controls inclusion, not independence or exact coverage. The geometric reserve and the random-tree count were not audited.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED · No direct use. Signed interactions do not provide a fractional packing of bounded rank with small pair load.
