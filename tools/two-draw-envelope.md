---
name: Two-draw criterion for universal independent limits
does: Decide from the marginal and a lag envelope whether every allowed stationary array inherits the independent limit.
use_when: Dependence ranges vary with row size and a truncation can miss the entire jump part.
kind: comparison
field: Limit theory
status: proved
checked: CHECKED by hand the layer formula and Bernoulli specialization. The functional limit and multiscale constructions were not reverified.
source: https://hexagonmath.org/2612.09450v1 Thm 7.1, eq. (7.2) and proof pp. 31–33, (1.1) p. 2
found: 2026-12-29
---

## Statement

PROVED. For each \(n\) let \(\mu_n\) be a real law converging weakly to zero point mass, \(b_n\) deterministic, and \(H\ge h_n(1)\ge\cdots\ge h_n(n-1)\ge0\) for fixed finite \(H\). Suppose the sum of \(n\) iid letters minus \(b_n\) converges in law to \(L\). Consider all stationary length-\(n\) rows with marginal \(\mu_n\) and two-window joint laws between \(e^{\pm h_n(k)}\) times their marginal products, at lag \(k=\min R-\max L\). Every such array has the same endpoint limit iff, for independent \(Y,Y'\sim\mu_n\),
\[
 \sum_{k=1}^{n-1}h_n(k)\,E\min(1,(n(Y-Y')^2-k+1)_+)\longrightarrow0.
\]
This also characterizes universal convergence of the partial sum paths, centered by \(\lfloor nt\rfloor b_n/n\), to the iid Lévy limit in Skorokhod \(J_1\) on \([0,1]\).

## Why it works

CHECKED. With \(r(t)=\#\{k:h_n(k)\ge t\}\) the sum is \(\int_0^H E\min(n(Y-Y')^2,r(t))\,dt\) by telescoping the capped cost. For unscaled Bernoulli letters of mean \(p\) this equals \(2p(1-p)\sum h_n(k)\). PROVED. At a fixed level split truncated fluctuations at \(\sqrt{r/n}\), controlling small letters by total variance and the rest by first moments plus the three-grid estimate. To force failure at short ranges the paper tilts disjoint iid block halves by products of centered signs. At macroscopic ranges it uses centered characteristic functions with conjugation so contributions from partially observed blocks have the same sign after combining two real perturbations.

## Limits

This is a worst-case equivalence over joint laws. Failing the test does not refute a limit for one specific process. It requires two-sided comparison of entire windows and the independent endpoint hypothesis.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED, no direct use. Independent limits of chosen path statistics do not imply a spectral bound on the full Wilson field.
