---
name: Exponential tilting with a common observation window
does: A bounded log weight becomes an acceptance test whose accepted auxiliary observation has a fixed law.
use_when: A proposal is scored only after a coarse partition or an auxiliary variable has been fixed.
kind: construction
field: Probability and rejection sampling
status: proved
checked: CHECKED by Codex by joint density factorization and an endpoint counterexample.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000001-threshold-ml-dsa/ideas/test-hidden/one-scalar-test.md#acceptance-with-exponential-noise Acceptance with exponential noise and Computing the accept bit
found: 2026-12-22
---

## Statement

**PROVED** in 000001 for the ideal shift identity. Let \(X\sim Q\), \(E\sim\mathrm{Exp}(1)\) independent and \(h\) a finite measurable log weight. For a measurable \(W\subset[0,\infty)\) with \(c=\int_W e^{-u}\,du>0\), suppose \(u\ge h(x)\) for almost every \((x,u)\) under \(Q\otimes du|_W\). Accept when \(U=h(X)+E\in W\). Then
\[
 P(X\in dx,U\in du,\mathrm{accept})
 = e^{h(x)}Q(dx)\,1_W(u)e^{-u}\,du .
\]
Thus acceptance costs a factor \(c\), and conditional on success the accepted observation is independent of \(X\), whose law is tilted by \(e^h\). One may retain any union of whole cells inside the common window. For noise truncated to \([0,B]\) require \(0\le u-h(x)\le B\) throughout and divide the right side by \(1-e^{-B}\).

## Why it works

**CHECKED.** Translate the density before integrating. Even retaining only a fraction \(a(u)\in[0,1]\) of each cell multiplies the second factor alone. For the note's discrete mask variant, fix a displayed residue \(v\) and keep a mask cell only if every difference \(v-r\) in it lies in the window. On a grid with geometric mass proportional to \(e^{-\delta j}\), each admissible pair contributes \(e^{h(x)}\) times its zero-shift mass for grid-aligned shifts, provided the chosen representatives do not wrap across a support endpoint. Sum over the cell. For a quadratic energy difference, precompute the linear and quadratic coefficients of the shift, so one scalar suffices.

## Limits

With \(h=1\) and \(W=[0,1)\) the actual acceptance is zero. A tail bound must pay for any failure of common support. Finite precision, smoothing and the note's implementation error budget were not checked. Textbook exponential rejection alone does not give the coarse observation guarantee without the support check.

## Tried on

- **Yang–Mills (2026-12-22) · ARGUED, failed for a global worst-case window.** Reweight a cut torus by its seam action. At the envelope \(b=\sup h\) even the entire tail window costs \(e^{-b}\). A growing gap \(b-\log E_Q e^h\) kills the test. The identity supplies no bound on this gap and no SU(2) selectivity.
