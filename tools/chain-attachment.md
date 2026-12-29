---
name: Endpoint test for contracting a curve against disjoint chains
does: Decide negative definiteness of a one-vertex extension of a union of type A diagrams.
use_when: A curve of square minus one may meet exceptional curves over several singular points.
kind: rigidity
field: Surface birational geometry
status: proved
checked: CHECKED by Codex by solving the discrete Green equation and checking both directions
source: https://arxiv.org/pdf/2612.40795 Theorem 3.2 proof, p. 8
found: 2026-12-26
---

## Statement

PROVED necessity and CHECKED converse. Let $M$ be a direct sum of path matrices of sizes $n\ge1$, diagonal $2$, adjacent entries $-1$, all others zero. For a nonnegative integral column $v$, the matrix
$$\begin{pmatrix}-1&v^t\\v&-M\end{pmatrix}$$
is negative definite iff $v=0$ or $v$ is one unit vector at the end of one path.

## Why it works

CHECKED. The Schur complement is $-1+v^tM^{-1}v$. On a path the inverse entry at $i\le j$ is $i(n+1-j)/(n+1)$, by second differences with zero endpoints at $0,n+1$. Its diagonal is at least $1/2$, at least one off the ends, and exactly $n/(n+1)$ at an end. Entries across blocks are zero and the others positive. Strict inequality excludes two units, even in distinct blocks.

## Limits

CHECKED. Here $M$ is positive definite. It is $-M$ that is negative definite, resolving a sign inconsistency in the text. The test does not establish that the geometric contraction exists.

## Tried on

- Yang–Mills (2026-12-26) ARGUED · No use seen. A real variable coupling loses the integral threshold.
