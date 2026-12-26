---
name: Coordinate bounds from gaps in reflection words
does: Lower-bound each simple-root coefficient of any reflection factorization by a reduced-word count.
use_when: A weighted short braid would permit a cheaper generator, but all reduced expressions avoid it.
kind: counting
field: Coxeter combinatorics
status: proved
checked: CHECKED by Codex by recounting the only possible two-letter excess
source: https://hexagonmath.org/2612.08304v1 §§2–3, coefficient theorem and subword lemmas
found: 2026-12-26
---

## Statement

PROVED. Let \((W,S)\) have a crystallographic root system with simple roots \(\alpha_s\) and \(s\alpha_r=\alpha_r+d_{s,r}\alpha_s\) for \(s\ne r\), \(d_{s,r}\in\mathbb Z_{\ge0}\). Assume **every** reduced word for \(w\) avoids a contiguous \(srs\) with \(d_{s,r}=1\). For any factorization \(w=t_1\cdots t_k\) into reflections with positive real roots \(\beta_i\), the coefficient of \(\alpha_s\) in \(\sum_i\beta_i\) is at least the number of \(s\)'s in a reduced word for \(w\). The counts agree because the avoidance excludes all noncommuting finite braid moves.

## Why it works

Expand a reflection recursively to \(sV_{\beta'}s\), where \(\beta'=s\beta\) is positive with height drop \(d\ge1\), stopping at simple roots. CITED root descent and deletion produce a reduced subword of the concatenation. Its parts inside each block are contiguous in the selected word. In each such part, adjacent occurrences of \(s\) must have intervening \(d_{s,r}\)-sum at least two. Zero would cancel them and one would commute them into a forbidden triple.

CHECKED. If \(\beta'=\sum x_r\alpha_r\), induction bounds the inner counts by \(x_r\). An excess requires both outside letters, \(d=1\) and exactly \(x_s\) inner occurrences. The \(x_s+1\) gaps need \(2x_s+2\), while reflection gives \(\sum_{r\ne s}d_{s,r}x_r=2x_s+1\). Sum the block bounds.

## Limits

A single expression without a visible triple is insufficient. In type \(A_2\) the triple itself has length three but root height two. Replacing height by reflection depth fails in affine \(A_2\) (§4). I did not replay the affine computation or Lean.

## Tried on

- Yang–Mills (2026-12-26) — No useful intermediate inequality for Wilson weights. Rank-one Weyl words have no such gaps.
