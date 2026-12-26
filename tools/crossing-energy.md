---
name: Lexicographic derivative bounds on crossing strips
does: Forces a dimension-dependent lower bound on the energy of offsets separated only at strip crossings.
use_when: One direction has growing aspect ratio while compactness supplies no convergence rate in the other.
kind: rigidity
field: Metric differentiation
status: proved
checked: Codex checked the endpoint errors, order of limits and line selection by hand and isolated the explicit lower bound. Differentiation theorems are cited.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-doubling-Hilbert-subset-with-no-finite-dimensional-bi-Lipschitz-embedding-September-25-2026/main.pdf §§3–5, derivative extrema, anisotropic energy and crossings
found: 2026-12-26
---

## Statement

**PROVED** argument, **CHECKED** quantitative form. Tile a rectangle $Q$ by whole $Nnr\times Nr$ blocks, with positive integers $N,n$, $r>0$. Repeat the same $N$ horizontal strips of height $r$ and $N$ vertical strips of width $nr$ in each block, one in each direction per color. Let $F:Q\to\mathbb R^k$ and $F_i$ on the union of open strips of color $i$ be $D$-Lipschitz, $D\ge1$, with $|F_i-F|\le Dr$. Suppose $|F_i-F_m|\ge\sqrt2 r$ wherever distinct colors coexist. Write $G_H^x$ for the $x$ derivative of the sheet selected by row color and $G_V^x,G_V^y$ for derivatives selected by column color. With normalized area averages and $N>(1+2D)^k$,
\[
 E=\left\langle n^2|G_H^x-F_x|^2+|G_V^y-F_y|^2\right\rangle_Q
 \ \ge\ \frac{(\sqrt2-1)^2}{8N^3}.
\]

Here is a sufficient condition for the opposite conclusion $E\to0$ along a sequence with $N,k,D$ fixed and $n\to\infty$. All pairs of squared derivative norms of all sheets lie almost everywhere in one fixed compact $K\subset[0,D^2]^2$ with lexicographic maximum $(A,B)$. For the rectangle sides $L_x,L_y$ require $r/\min(L_x,L_y)=o(n^{-2})$. Suppose vectors $u,v$ of norms at most $D$ satisfy
\[
 0\le A-|u|^2\le n^{-4},\quad |B-|v|^2|\le n^{-4},\qquad
 \langle|F_x-u|^2+|F_y-v|^2\rangle_Q\le4n^{-8}.
\]
Thus these requirements and the crossing separation cannot persist together.

## Why it works

Pick a block of energy at most $E$. In each strip select a segment along its long traversal direction where the corresponding weighted mean square is at most $2NE$, by Fubini. Absolute continuity and Cauchy–Schwarz bound the oscillation of $(F_i-F)/r$ on either chosen line by $\omega=N\sqrt{2NE}$. At the own-color intersections this gives $N$ vectors of length $\le D$. Compare each pair via its mixed intersection. Distances are at least $\sqrt2-2\omega$. If this exceeds one, disjoint half-balls contradict the volume bound. This gives the stated constant.

For the converse, integration along entire rows gives $|\langle G_H^x\rangle-u|\le 2Dr/L_x+2n^{-4}$. Expand the square around $u$ and use $|G_H^x|^2\le A$ to get mean square $o(n^{-2})$. On vertical strips integrate the horizontal derivative separately over width $nr$. The error becomes $2D/n+2n^{-4}$, enough for $\langle A-|G_V^x|^2\rangle\to0$. For every $\epsilon>0$, compactness gives $t\le B+\epsilon$ on $(s,t)\in K$ with $s>A-\delta$ for some $\delta>0$. The rest has relative area at most the mean deficit divided by $\delta$. Hence $\limsup\langle|G_V^y|^2\rangle\le B$. Now the full-height integral gives $|\langle G_V^y\rangle-v|\le 2Dr/L_y+2n^{-4}$. Expanding the square around $v$ gives $o(1)$, enough on the short traversal.

## Limits

One sheet must serve both strips of each color. The second estimate has no specified rate. Keep the packing dimension and number of colors fixed as the aspect ratio grows. Partial derivatives need not exist at the intersections themselves.

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, no direct gap application.** This tests a proposed fixed-dimensional bi-Lipschitz representation of boundary data, if one can realize such crossing sheets. A low-rank approximation in mean square has no pointwise crossing requirement.

