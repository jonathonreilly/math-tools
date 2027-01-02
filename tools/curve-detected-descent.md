---
name: Curve tests for limits and descent of numerical classes
does: Recover real numerical classes from convergent curve degrees and test descent by rational stabilizer weights.
use_when: Approximating line bundles are available but the limiting weight is irrational and descent may hold only in the limit.
kind: algebraic
field: Algebraic geometry
status: proved
checked: Codex checked the rational minor argument, passage to the real kernel and finite curve reconstruction. Étale finiteness and moduli inputs not rebuilt.
source: https://arxiv.org/pdf/2612.37453v1 Proposition 5.3, Lemma 5.13, Theorem 5.15 and Appendix A, Proposition A.8 and Theorem A.11, PDF pp. 31, 34–36 and 44–48
found: 2026-12-29
---

## Statement

PROVED · On a finite type quasi-separated algebraic stack \(\mathcal X\) over an algebraically closed field \(k\), let \(N^1_\mathbb Q\) be line bundles modulo equality of degrees on **all maps** of smooth projective curves, tensored with \(\mathbb Q\). For a prime \(\ell\ne\operatorname{char}k\),
\[
\dim_\mathbb Q N^1_\mathbb Q\le
\dim_{\mathbb Q_\ell}H^2_{\rm et}(\mathcal X,\mathbb Q_\ell(1))<\infty .
\]
Thus if a sequence of real numerical classes has a finite limiting degree on each curve, these degrees come from a unique real numerical class.

PROVED · Descent step of Thm 5.15 in reusable form. Suppose \(\pi:\mathcal X\to X\) has injective rational numerical pullback, whose image is the common kernel of rational degree tests \(d_i\) on \(\mathcal X\). A limit as above descends uniquely to \(N^1(X)_\mathbb R\) iff each limiting test vanishes. In the paper's good moduli situation the tests are curves from compactified product configurations of one-parameter subgroups of connected stabilizers at closed points.

## Why it works

CHECKED · For \(r\) independent classes select \(r\) curve tests with an invertible rational degree matrix. Pull any \(\mathbb Q_\ell\)-relation of Chern classes back to those curves. CITED · Kummer functoriality and the curve degree identification. The same determinant remains nonzero over \(\mathbb Q_\ell\), ruling out the relation. PROVED · The paper uses a smooth atlas and its Čech nerve for finite coefficients, then finite inverse systems degree by degree and reduction modulo \(\ell\) to get finite generation. CITED · The underlying étale finiteness inputs.

CHECKED · Once a basis is fixed, invert the degree matrix on that basis to recover converging coordinates. The possibly infinite family of tests spans a finite-dimensional rational dual subspace, so finitely many suffice before extending scalars. In the paper each product degree is the difference of weights at zero and infinity. CITED · Stabilizer descent after clearing component orders. The limiting weighted degree is obtained by integrating uniformly approximating polynomials against a fixed integrable filtration function on each curve.

## Limits

This concerns numerical classes. It does not produce a canonical line bundle representative. The descent criterion requires its rational input. Neither ampleness nor uniform positivity follows from pointwise convergence. The paper uses a separate movable-curve lower bound in §6.

## Tried on

- ARGUED · Yang–Mills (2026-12-29) — No direct use seen. A fixed finite-rank space of all pressure defects has not been identified. Independent errors on more and more cutoff-dependent coordinates defeat finite degree tests.
