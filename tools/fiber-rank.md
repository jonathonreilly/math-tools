---
name: Detecting excess spectral multiplicity by local Gram matrices
does: Bounds the measure of fibers with too many visible states by a Gram eigenvalue and a trace error.
use_when: Hilbert spaces vary but finitely many common local probes have convergent correlations.
kind: decay-and-gaps
field: Constructive field theory
status: proved
checked: CHECKED here by a direct min–max argument with an integrated error estimate
source: https://mathpreprints.org/LXLMB.XRCJJ/v1.pdf §3, Lemmas 3.2–3.3 and proof of Proposition 3.1 steps 2–4, pp. 10–17
found: 2026-12-26
---

## Statement

PROVED for a second state. CHECKED general form. On a finite measure set \(B\), let \(V(p):\mathbf C^N\to\mathcal H_p\) be a measurable family of probes, \(Q(p)\ge0\) trace class with integrable trace. On measurable \(E\subset B\), suppose a \(k\)-dimensional subspace of each fiber satisfies for every unit \(w\) in it
\[
 c\le A\|V(p)^*w\|^2+b\,\mathrm{Tr}\,Q(p),\qquad c>0,\quad A,b\ge0 .
\]
Then, padding eigenvalues by zeros in decreasing order,
\[
 c|E|\le A\int_B\lambda_k(V^*V)\,dp+b\int_B\mathrm{Tr}\,Q\,dp .
\]
The source uses \(k=2,\ A=4(2\pi)^d,\ b=2C_*^2\). With fixed probes, convergence of their Gram matrices in integrated operator norm to rank \(<k\) kills the first term in the limit.

## Why it works

CHECKED. Choose a unit vector in that subspace orthogonal to the first \(k-1\) left singular directions. Its squared response is at most \(\lambda_k\). Integrate pointwise, with no measurable choice needed. The paper obtains the premise by splitting a localized, energy-filtered map into a finite sum plus a Hilbert–Schmidt tail, bounding the product with its adjoint by twice the two diagonal products, then averaging spatial translates. The tail has small integrated trace even without a uniform fiber bound.

## Limits

CITED in the paper and not verified here are mixing and localization inputs behind the uniform lower bound. Its one-particle argument works below a two-particle threshold already separated from zero. A single invisible state, or exceptional fibers of vanishing measure, escape a test without the corresponding premise. Probe convergence alone is insufficient.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, open. Use counting measure on the spatial torus and count every neutral excitation with normalized transfer power above a fixed threshold. Start with \(k=1\) on the vacuum complement. Kill the proposal if a low mode is orthogonal to all the smeared probes, or if averaging over a growing momentum set hides one exceptional momentum. Even success needs a bound for the sum below threshold. See the transfer test in coverage.md.
