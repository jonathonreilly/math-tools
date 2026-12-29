---
name: A subadditive cost for three-terminal elimination
does: Charges the logarithmic determinant pivot to three incoming response matrices even when star elimination alone loses.
use_when: A network is assembled from pieces with at most three boundary vertices and scaling preserves the response law.
kind: local-to-global
field: Weighted spanning trees
status: proved
checked: CHECKED by Codex for the Schur pivot, cost matching and scale derivative. The full Hessian estimates and Lean proof were not replayed.
source: https://doi.org/10.5281/zenodo.25652861 §§2–5 pp. 2–5, Lemmas 4–8
found: 2026-12-26
---

## Statement

PROVED. Put \(J(x)=(2/\pi)\int_0^x\arctan(t)\,dt/t\). For nonnegative triangle conductances \(A=(a,b,c)\), \(P=ab+bc+ca\), set
\[
C(A)=\begin{cases}\sum_{v=a,b,c}J(v)&P\le1,\\
\log P+\sum_{v=a,b,c}J(v/P)&P>1.\end{cases}
\]
Sums count multiplicities. Then \(C(A+B)\le C(A)+C(B)\). For each pair \(ij=12,23,31\), put a triangle \(A_{ij}\) on \(x,i,j\). Sum the two weights on \(xi\) to get \(X_i\), and call the weight on \(ij\) \(r_{ij}\). If \(d=\sum X_i>0\) and \(W_{ij}=r_{ij}+X_iX_j/d\), then
\[
\log d+C(W)\le\sum_{ij}C(A_{ij}).
\]
Consequently for a finite connected weighted multigraph of treewidth at most three with positive weights \(w_e\), the log of the sum of products of weights over spanning trees is at most \(\sum_e J(w_e)\).

## Why it works

CHECKED. Eliminating \(x\) gives exactly the pivot \(d\) and response \(W\) by a Schur complement. A star of conductances \(P/a,P/b,P/c\) indexed by opposite edges realizes the same triangle, with pivot \(P^2/(abc)\) for positive coordinates. Since \(J(x)-J(1/x)=\log x\), its cost net of the log pivot is the second branch.

PROVED. Lemma 4 compares both realizations by scaling. Lemma 5 proves diminishing partial derivatives across the switch, yielding subadditivity by integration. Maintain \(\log\det L_{II}+C(A)\le\sum J\) for boundary response \(A\) and interior Laplacian block \(L_{II}\), each component touching a port. Parallel gluing adds responses and multiplies determinants. If a triangle branch is present, move its two incident weights to adjoining cells, add back its opposite edge at the end, and use subadditivity. Two remaining star centers connect through a degree-two vertex, so series elimination suffices.

CHECKED. For the difficult case of three star branches let \(\sigma(A)=\partial_{\log\lambda}C(\lambda A)|_1\). It is at most 2 everywhere and at least 1 on a star, since there it equals \(2-(2/\pi)\sum\arctan(v/P)\) and the normalized pair sum is \(1/P\le1\). Scale all cells down together. The left minus right has derivative at most \(1+2-3=0\) in log scale. Its value at scale one is bounded above by its value at the first triangle switch. This closes the induction through bags of size four.

## Limits

A single star-to-triangle step can lose. Extra terminals change the response space. The paper's complete graph example at weight \(\pi/n\) defeats the unrestricted inequality for \(n\ge23\).

## Tried on

- Yang–Mills (2026-12-26), ARGUED, open as a test of a proposed boundary cost. Compare two realizations of the same blocked boundary kernel **including** the scalar normalization, then differentiate their difference under joint scaling. First try one SU(2) link shared by several faces. A new independent boundary invariant invalidates any pair-only cost. The Gaussian determinant by itself also works for U(1).
- Kenyon's planar spanning-tree conjecture (2026-12-26), ARGUED, open. Try four-port planar responses and check whether the maximal outgoing scaling derivative plus the pivot can exceed the incoming lower bounds.
