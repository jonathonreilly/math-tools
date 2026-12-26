---
name: Unbounded PSD rank from dyadic corners
does: Exclude a finite quantum realization by a rescaled limit of finite Hankel rectangles.
use_when: Residual probabilities approach consecutive chord slacks after positive row and column scalings.
kind: counterexample
field: Quantum information and probability
status: proved
checked: CHECKED by Codex via a semialgebraic projection and the block compactness argument
source: https://hexagonmath.org/2612.08311v1 §3.2, equation (8)
found: 2026-12-26
---

## Statement

PROVED. Let \(H_{uv}=p(uv)\) for finite words. Suppose for every \(n\) the square \(S_{ij}=(2^i-2^j)(2^i-2^{j+1})\), \(0\le i,j<n\), is an entrywise limit of rectangles of \(H\) rescaled by positive row and column factors. Then finite rectangles of \(H\) have unbounded Hermitian positive semidefinite rank. In particular no fixed finite-dimensional quantum instrument generates these probabilities. Rank \(q\) here means \(H_{uv}=\mathrm{tr}(P_u Q_v)\) with positive semidefinite factors of size \(q\). For an instrument take the state after \(u\) and the adjoint effect for \(v\).

## Why it works

PROVED. Realify to size \(d=2q\), absorbing a factor of two. Write each PSD factor as a sum of \(d\) real outer products. The cross inner products form a matrix of rank at most \(d\), with each \(d\times d\) block having squared Frobenius norm equal to its target entry. Approximate successively larger squares within \(1/n\), pad with zeros and take a diagonal limit. Entries stay bounded individually, minors persist, and factoring the limit gives simultaneous factors for every \(i,j\).

The paper differentiates the row vectors over a sequence field with \(X=[2^i]\) and \(X'=1\). The identities for fixed columns are linear in the differentiated matrix, \(2^i\) and 1, so a finite basis suffices to enforce all at one index. The diagonal slope would be \(-2^i\), impossible at the zero of a sum of squares.

## Limits

CHECKED by a different argument. From simultaneous factors take the set of \((x,y)\) for which some \(P\succeq0\) satisfies \(\mathrm{tr}(PQ_j)=y-3\cdot2^jx+2\cdot4^j\) for all \(j\). Only finitely many linear equations are independent. Projection is semialgebraic (CITED, Tarski–Seidenberg) and convex. The set contains every \((2^i,4^i)\) and lies above every chord line. Its boundary contains infinitely many segments of different slopes. A finite polynomial sign description forces a nonzero product to vanish on all these lines, impossible. The two consecutive zeros ensure nonnegativity only on the discrete grid. No uniform error tolerance follows. I did not replay the automaton reduction or its Lean project.

## Tried on

- Yang–Mills (2026-12-26) — A test for exact finite memory only. Even a gapped transfer operator can have infinite rank. No gap application.
- Positive realization problem — Try this before looking for a finite cone. A positive rescaling must separate by row and column.
