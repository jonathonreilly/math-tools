---
name: Disjoint supports from equality patterns on pairs of triples
does: Factors overlapping tables into coherent blocks indexed by their essential arguments.
use_when: After thinning, all equalities between two tuple-indexed tables depend only on order and overlap.
kind: logic
field: Infinitary combinatorics
status: proved
checked: Codex checked the coordinate replacement and coherence of the induced bijections.
source: https://github.com/jrusakie/erdos-1167/blob/3e3100727309b16181739a0f9b6eaa3bc1bd8241/proof.md §§4.4–6 and https://github.com/jrusakie/erdos-1167/blob/3e3100727309b16181739a0f9b6eaa3bc1bd8241/counterexample.md §3.3, Claims A–B
found: 2026-12-26
---

## Statement

**PROVED** (combinatorial step). Let \(X\) be an infinite linear order, and \(Y\subset X\) infinite with infinitely many elements of \(X\) strictly between any two distinct points of \(Y\) and on either side of each. For \(0\le n\le3\), increasing \(n\)-tuples \(t\) from \(X\) have entries \(x_t(i)\) in a common set indexed by fixed lists \(I_n\). Assume truth of \(x_t(i)=x_r(j)\) depends only on \(i,j\), arities and the joint ordered pattern of \(t,r\), including coincidences.

Each \(i\in I_n\) has a set \(D_i\) of essential positions. Its entry depends only on \(u=t[D_i]\). Equal entries even from different lists have equal essential subtuples. For \(u\subset Y,\ |u|\le3\), collect **all** values from tuples of \(X\) whose essential subtuple is \(u\). These blocks are disjoint, each of size at most \(\sum_n|I_n|\), and are coherently bijective for equal sizes of \(u\) by keeping the list index fixed.

## Why it works

**CHECKED** Mark a position if changing only it changes the entry. Pattern invariance makes this uniform, interchanging the two tuples if necessary. Tuples agreeing at marked positions can each move to their coordinatewise maximum from right to left without changing a marked position. For an alleged equality place the joint pattern in \(Y\). If an essential point on the left occurs inessentially on the right, move the latter copy aside. Now perturb the left point without crossing any other point. Joint pattern and equality persist but essentiality forbids this. Thus supports coincide. Insert unused coordinates in the gaps to reproduce any two presentations of a value over a new essential subtuple. Pattern invariance makes the transported value independent of presentation, and composition keeps the same index.

## Limits

The premise concerns cross-list equalities. Separate homogeneity within each table need not suffice. In the companion proof a colouring of six-sets records deciding antichains and overlaps for names on at most three arguments. The thinning uses a CITED partition relation. I did not replay the forcing proofs, their Lean-to-model interpretation or the large-cardinal assumptions.

## Tried on

- Erdős 1167 and 1218 (2026-12-26) — PROVED frame step used in the conditional independence argument for 1167. ARGUED the GCH case needs a replacement for the large supply of Cohen coordinates. The paper leaves it open.
- Yang–Mills (2026-12-26) — ARGUED no quantitative use. Thinning to an order-homogeneous set need not preserve spatial density.
