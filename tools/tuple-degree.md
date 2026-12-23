---
name: Permutation degree from centered tuple transitions
does: Control the L2 mass at one polynomial degree by the transition of a single tuple after coordinatewise centering.
use_when: A distribution of permutations can be followed on small tuples but explicit irreducible Fourier matrices are unavailable.
kind: bound
field: Representation theory of the symmetric group
status: proved
checked: Codex checked the multiplicity count conditional on branching, the tableau bound and row-column estimate.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000112-quantum-feistel-beyond-birthday/quantum-feistel-beyond-birthday.pdf §8.3, Definition 8.5 and Lemma 8.6, pp. 9–10
found: 2026-12-22
---

## Statement

**PROVED**. On a set $V$ of $N$ elements let $\pi$ be random and $G$ any event. Write $L$ for the density of the subprobability $\Pr(G,\pi\in\cdot)$ relative to uniform probability on the symmetric group. Let $L_t$ be the part in degree at most $t$ orthogonal to degree at most $t-1$, using polynomials in the indicators $[\pi(x)=y]$, $1\le t\le N$.

On $V^t$ with counting measure set $Kf(X)=\mathbb E[1_G f(\pi X)]$, $E_i$ the uniform average in coordinate $i$, and $\Pi=\prod_i(I-E_i)$. Let $H_t$ consist of functions zero on repeated-coordinate tuples and with every coordinate sum zero. Then
$$
 \|L_t\|_2^2\le {N\choose t}\|K|_{H_t}\|_{\rm HS}^2
 \le {N\choose t}N^t\|K|_{H_t}\|^2,\qquad
 \|K|_{H_t}\|^2\le 2^t\max_{X\ {\rm distinct}}\sum_{Y\in V^t}|(K\Pi)(X,Y)|.
$$

## Why it works

**CITED** branching for symmetric groups and Plancherel. The distinct-tuple representation is induced from the trivial representation of $S_{N-t}$. Its new irreducibles have first row $N-t$. For a shape $\lambda$ at this level the multiplicity is the number $f^{\lambda^-}$ of standard tableaux after deleting the first row. The complement of $H_t$ within distinct tuples comes from omitting a coordinate and so contains no new copies.

**CHECKED**. A tableau is determined by its $t$ entries below the first row and their relative tableau. Thus $f^\lambda\le{N\choose t}f^{\lambda^-}$, bounding the ratio of the Plancherel weight to the tuple multiplicity. For the last inequality $K\Pi$ agrees with $K$ on $H_t$. The output there vanishes off distinct tuples. Restrict rows accordingly, but retain all columns. Each column has absolute sum at most $2^t$ by expanding the centering product and using substochastic column sums. Apply the Schur test.

## Limits

$\Pi$ itself need not preserve distinct support. Conditioning on $G$ divides the density by $\Pr(G)$ when positive. The dimension loss can swamp a bound on transitions unless many independent factors contract the same space.

## Tried on

- Yang–Mills (2026-12-22) — **ARGUED**, no direct use. Replica permutations on a fixed set of copies are a possible application, but polynomial degree there does not bound the number of electric representation sectors.
- Shuffle cutoff (2026-12-22) — **ARGUED**, untested for shuffles with inaccessible Fourier spectra. Center one tuple first. If composing the available independent stages cannot beat the tableau and dimension factors, this gives no mixing bound in that degree.
