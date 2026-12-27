---
name: Size-aware spectral points for two-site states
does: Lists every multiplicative, additive monotone of bipartite vectors under probabilistic local operations, as power traces of the reduced density.
use_when: Tensor rank arguments fail because they ignore how large the coefficients are.
kind: comparison
field: Quantum information
status: proved
checked: Claude Opus 5.6 read Theorem 4.1 and the operator inequality it rests on; the transfer matrix reading was compared numerically on one random matrix.
source: https://arxiv.org/abs/1807.05130 Theorems 3.1 and 4.1
found: 2026-12-27
---

## Statement

PROVED in the source. Consider finite-dimensional vectors \(\psi\in H_1\otimes H_2\), not normalized, up to local unitaries, with direct sum, tensor product, and the order given by local operations with classical communication that may fail. The functionals that are additive on direct sums, multiplicative on tensor products, normalized on diagonal tensors with unit coefficients and monotone in this order are exactly
\[
f_\alpha(\psi)=\operatorname{Tr}\bigl[(\operatorname{Tr}_2|\psi\rangle\langle\psi|)^\alpha\bigr],\qquad 0\le\alpha\le1 .
\]
They satisfy \(f_\alpha(\sqrt p\,\psi)=p^\alpha f_\alpha(\psi)\). The case \(\alpha=0\) is matrix rank, and \(\alpha=1\) is the squared norm. They determine the optimal rate of conversion between many copies at a given exponential success probability.

## Why it works

Monotonicity under a local measurement reduces to \([\operatorname{Tr}(X^*X)^\alpha]^{1/\alpha}\ge[\operatorname{Tr}(X^*\Pi X)^\alpha]^{1/\alpha}+[\operatorname{Tr}(X^*(1-\Pi)X)^\alpha]^{1/\alpha}\), superadditivity of the Schatten quasi-norm for positive operators. A general duality theorem for ordered semirings turns the list of monotones into the conversion rates.

## Limits

Finite dimension. In infinite dimension \(f_\alpha\) may be infinite for small \(\alpha\). For three or more sites the full list is not known; see the entry on many-site Rényi functionals.

## Tried on

- Yang–Mills mass gap (2026-12-27): for the kernel of \(T^t\), \(T\) a positive transfer matrix, \(f_\alpha=\operatorname{Tr}T^{2\alpha t}\), so the box criterion \(2\log Z(r)-\log Z(2r)\) is the order 1/2 entropy. This is a dictionary. Open: whether more than two sites give a stronger doubling law. Any law valid for all tensors also holds for free photons.
