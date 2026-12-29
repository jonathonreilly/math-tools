---
name: Quartic repair of a three-channel determinant defect
does: Convert a small negative determinant into a nonnegative coupled energy using only mixed quartics.
use_when: A three-by-three Hermitian compression has good two-coordinate minors but a phase may flip the determinant.
kind: bound
field: Matrix inequalities
status: proved
checked: CHECKED by Codex by interlacing, clipping a large modulus and expanding Heron's inequality.
source: https://github.com/diegoxfx/quantum-spin-preprints/blob/aa09278d736df9a3bc8766fed7d20906d8c2c20f/papers/unitary-graphs/unitary-graphs.pdf §3, Lemma 3.1, p. 6
found: 2026-12-28
---

## Statement

PROVED in the argument of Lemma 3.1. Let $W$ be Hermitian of order three with diagonal one, $|W_{ij}|\le1$ and $\det W\ge-3h/4$ for $h\ge0$. For every $r\in\mathbb C^3$,
\[
 h+r^*Wr+\tfrac14\sum_{i<j}|r_i|^2|r_j|^2\ge0.
\]
Thus if $2P=h+r^*Wr+S_2+S_3$ with $S_j$ the elementary symmetric functions of the squared moduli, $P\ge3S_2/8+S_3/2$.

## Why it works

CHECKED at most one eigenvalue is negative. If it is $-\delta$, the others $b,c$ obey $bc\ge\delta(b+c)=\delta(3+\delta)$ by the sum of second minors, hence $\delta\le\sqrt h/2$. The bound by the full squared norm would lose the case of one large coordinate. Fix phases and lower any modulus exceeding the sum of the other two to that sum. Along this change the derivative with respect to the large modulus is at least twice its excess. At the resulting triangle, Heron's identity gives $4S_2-S_1^2\ge0$, including degeneracies. The expression is bounded below by $(\sqrt h-S_1/4)^2$ there.

## Limits

The source bounds the determinant by comparison to a zero-phase Gram matrix. This scalar repair assumes that bound. It does not certify all first contacts. I did not run the source’s separate finite checks.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED test a three-channel plaquette compression after normalizing diagonal weights. Require a determinant defect charged to a local action deficit and mixed quartic coefficients at least $1/4$ in the same normalization. A negative two-channel minor kills it immediately. Open, with no sum over scales or trace estimate supplied.
