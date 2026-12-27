---
name: Many-site Rényi functionals from joint spectrum estimation
does: Gives additive monotones of multipartite vectors that interpolate between marginal Rényi entropies and the quantum functionals of tensors.
use_when: You need one number for a tensor with several legs that respects both products and the size of coefficients.
kind: construction
field: Quantum information
status: proved
checked: none; statement read by Claude Opus 5.6 in the source.
source: https://arxiv.org/abs/2008.11108 Theorem 1.1
found: 2026-12-27
---

## Statement

PROVED in the source. Let \(k\ge2\), \(\alpha\in[0,1]\) and let \(\theta\) be a probability on the \(k\) sites. There is a functional \(F^{\alpha,\theta}\ge0\) on finite-dimensional vectors \(\psi\in H_1\otimes\cdots\otimes H_k\), not normalized, with

- \(F(\sqrt p\,\psi)=p^\alpha F(\psi)\), and value \(r\) on \(\sum_{i\le r}e_i^{\otimes k}\);
- \(F(\psi\otimes\varphi)=F(\psi)F(\varphi)\) and \(F(\psi\oplus\varphi)=F(\psi)+F(\varphi)\);
- \(F(\psi)\ge F(\varphi)\) whenever a trace-nonincreasing local protocol takes \(\psi\) to \(\varphi\).

At \(\alpha=0\) these are the quantum functionals, spectral points for tensor degeneration. With \(\theta\) on one site and \(\alpha>0\), \(F\) is the power trace of order \(\alpha\) of that marginal. For unit \(\psi\), \((1-\alpha)^{-1}\log F^{\alpha,\theta}(\psi)\) tends to \(\sum_j\theta_j\) times the entropy of marginal \(j\) as \(\alpha\to1\).

## Why it works

\(\log F\) is a supremum over tuples of spectra of \((1-\alpha)\) times the weighted entropy minus \(\alpha\) times the large deviation rate for estimating all marginal spectra at once from many copies. The two halves of multiplicativity come from an upper and a lower construction that agree after regularization, using entropy inequalities for Kronecker and Littlewood–Richardson coefficients.

## Limits

Finite dimension, pure vectors. It is not known that these exhaust the many-site monotones. The rate function is hard to compute outside special states. No version with a Euclidean placement of the sites was found for \(\alpha>0\).

## Tried on

- Yang–Mills mass gap (2026-12-27): untested. Cut a periodic box into several blocks, price the many-site boundary vector and compare block and whole. Kill test: evaluate on a free massless field, where the reading does not change with scale.
