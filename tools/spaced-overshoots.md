---
name: Exponential savings at overlapping stopping times
does: Multiply conditional gains at random scales while charging skipped or simultaneous tests to long jumps.
use_when: A single increasing path is sampled at many dependent crossing times and each successful trial reads the next step.
kind: multiscale
field: Probabilistic transfer operators
status: proved
checked: CHECKED by hand the stopped-product normalization and a general exponential bound. Analytic envelope construction not audited.
source: https://hexagonmath.org/2612.09459v1 §§3.2–3.3, (3.4)–(3.6), pp. 8–9
found: 2026-12-29
---

## Statement

PROVED there in the log-denominator process. CHECKED abstraction. Let adapted increasing heights \(L_0=0,L_n\) have jumps \(Z_n>0\). For \(J\ge1\) let \(n_l\) be stopping times of first crossing ordered positive targets spaced by more than \(K\ge1\), all reached by deterministic \(N\). Put \(G_l=\{Z_{n_l}\le K\}\). Assume \(E_l\subseteq G_l\) is measurable at \(n_l+1\) with conditional probability at \(n_l\) at least \(p1_{G_l}\), \(0<p\le1\). If for each \(n\le N\)
\[
 E[e^{s(1+Z_n)1_{Z_n>K}}\mid\mathcal F_{n-1}]\le e^b,\quad s>0,\quad bN\le sJ/4 ,
\]
then for \(0<\tau<1\),
\[
 E\prod_{l=1}^J(1-\tau1_{E_l})\le e^{-sJ/4}+(1-\tau p)^{J/2}.
\]

## Why it works

CHECKED. One jump crosses at most \(1+Z_n\) targets and a good stop is isolated. Successive conditioning and Markov give probability at most \(e^{-sJ/4}\) for more than half bad. Divide each factor by \(1-\tau p1_{G_l}\). The ratio has conditional mean at most one and all preceding ratios are known, since a tied stop is bad and gives ratio one. Thus the product of ratios has expectation at most one. Restore the denominators on the event of at least half good. This avoids conditioning the trials on future success counts.

## Limits

A marginal tail cannot replace the conditional estimate. Longer lookahead needs additional spacing or another argument. In the paper the loss before the frequency scale is logarithmic in frequency.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED, untested for S1a. If an exploration of a winding contribution gives repeated conditional suppression by noncommuting transports, charge scales skipped by large blocks here. Kill the proposal if the reveal time leaks future signs, if bad jumps have no uniform exponential moment, or if absolute weights have already lost the bulk cancellation. The counting lemma alone is group-blind.
