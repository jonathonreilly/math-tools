---
name: Directed cut extension with height correction
does: Extend terminal cuts to a metric space while preserving a prescribed Lipschitz height and terminal separation.
use_when: A one-sided height budget vanishes on tight pairs and local cut variation is bounded.
kind: comparison
field: Metric embeddings
status: proved
checked: CHECKED by Codex by recomputing both scale cases and the sweep factor
source: https://hexagonmath.org/2612.09501v4 §2.1 (2.2) p. 6 and Lemma 10.1 p. 42
found: 2026-12-29
---

## Statement

PROVED within Lemma 10.1, isolating its input after the treewidth step. Let X be a finite metric space, h real 1-Lipschitz, Z a nonempty subset. Give nonconstant subsets S of Z nonnegative weights. Assume their weighted disagreement is at least \(c d\) on Z, mass nonconstant on any terminal ball of radius r is at most \(V r\) with \(V>0\), and \(h(j)-h(i)<d(i,j)/4\) whenever \(i\in S,j\in Z\setminus S\) in a positive row. Then a cut measure on X has one-masses h plus a common constant, disagreement at most d on X and at least \(cd/(512V)\) on Z.

## Why it works

For each row take \(a(x)=\min_{i\in S}(d(i,x)+h(i)-h(x))\), \(b(x)=\min_{j\notin S,\ j\in Z}(d(j,x)+h(x)-h(j))\). Write \(L=a+b\), \(g=[2b/L-1/2]_{[0,1]}\). L is at least 3/4 of the sum of the two witness distances. Thus g extends the bit. For \(s=d(x,y)+h(x)-h(y)\), both \(a_y-a_x,b_x-b_y\le s\), so \(g_x-g_y\le 2s/\max(L_x,L_y)\) by expanding the cross product in both ways.

Put \(R=\max(d(x,y),d(x,Z),d(y,Z))>0\). Only rows varying in the terminal ball of radius 16R around a nearest terminal to x matter. For instance if all are ones then \(a\le2R\) at both points and \(g<1\) would give \(L<8R\), forcing an opposite terminal within the ball. If both L are below \(R/8\), the witnesses at x and y lie within \(R/6\), so \(R=d(x,y)\) and the row hypothesis gives \(h(y)-h(x)\le2R/3\). In either case the drop is at most \(16s/R\). Integrate row thresholds of g, scaling weights by \(1/(512V)\). Directed drops \(a_{xy}\) now cost at most \(s/2\). Add threshold cuts of h minus the current one-mass. Final disagreement is \(\max(2a_{xy}-h(x)+h(y),2a_{yx}-h(y)+h(x))\), as required.

## Limits

Threshold sweeps use Lebesgue measure over a common bounded interval containing the values. They only add disagreement. The slope condition goes in one direction. Obtaining such rows with bounded V is the difficult earlier step, not checked here.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED. No direct use seen. Encoding a boundary cost by cuts would need V independent of the lattice mesh. Sum masses of rows changing on one small ball to test this first.
