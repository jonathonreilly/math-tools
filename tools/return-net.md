---
name: Return probability nets for lattice averages
does: Compresses every nearest-neighbor average on an even torus with a side-independent bound on the fraction of modes retained.
use_when: Typical eigenvalues are small but a few modes prevent a uniform contraction.
kind: bound
field: High-dimensional probability
status: proved
checked: Codex checked the pair count including winding walks and the volume packing
source: https://arxiv.org/pdf/2612.37337 Lemma 9.2 proof p. 32
found: 2026-12-29
---

## Statement

PROVED · quantitative form in the proof. On the even torus \((\mathbb Z/L)^d\), \(L\ge4\), put \(N=L^d\) and let \(K\) average the \(2d\) neighbors. Use normalized Euclidean norm. For \(0<\zeta\le1\), \(k=\lfloor d\zeta^2/16\rfloor\ge1\), the image of the unit ball has a \(\zeta\)-net with centers of norm at most one and cardinality at most
\((1+4/\zeta)^{N2^{-k}}\).

## Why it works

PROVED. Retain the modes of modulus above \(\zeta/2\). For retained dimension \(m\),
\((m/N)(\zeta/2)^{2k}\le \operatorname{tr}(K^{2k})/N\), a return probability.

CHECKED. A displacement divisible by even \(L\) has even coordinate counts, including walks that wind. Pair positions of equal coordinate. Each fixed pairing costs \(d^{-k}\), and at most \((2k)^k\) pairings occur. Hence \(m/N\le(8k/(d\zeta^2))^k\le2^{-k}\). Discarded modes cost at most half the tolerance. Pack balls of radius \(\zeta/4\) around a maximal separated subset of the retained unit ball to pay the other half.

## Limits

ARGUED. A small fraction of \(N\) is still extensive. No estimate here controls the entropy cost of all unsmoothed configurations. Application of the net to availability was not checked.

## Tried on

- CHECKED · Yang–Mills (2026-12-29), failed as a direct dimension-four shortcut. For \(d=4,\zeta\le1\) the chosen \(k\) is zero. Enlarging the torus does not improve it.
