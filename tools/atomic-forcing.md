---
name: Absolute continuity from singular forcing
does: Gives a density for a stationary observable by ruling out stationary points along its flow.
use_when: Dependent phases make convolution unavailable but sample paths solve a second-order equation.
kind: rigidity
field: Probability and real analysis
status: proved
checked: Codex checked the zero-set argument and the stationarity step by hand.
source: https://github.com/Javilop/erdos-878-prime-powers/blob/e8a4673c1e7f64fe6ca8f7fd4cb2ef8788f7e1a8/paper.pdf p. 6, proof of Theorem 3
found: 2026-12-26
---

## Statement

**PROVED** in the paper for the periodic prime sum. **CHECKED** The same proof gives the following form. Let \(g(t)\) be jointly measurable with time-independent one-point law. Almost surely on compact intervals let \(g\) be Lipschitz, \(v=g'\) have a representative of bounded variation, \(g\ne0\) almost everywhere and \(Dv+2v\,dt+g\,dt\) be a singular measure. Then \(g(0)\) has an absolutely continuous law.

## Why it works

**CHECKED** The classical derivative of \(v\) equals the density of the absolutely continuous part of \(Dv\) almost everywhere, hence \(v'=-2v-g\). At differentiability points accumulated by zeros of \(v\), \(v'=0\). Thus \(\{v=0\}\) is null because \(g\ne0\) almost everywhere. The one-dimensional area formula (CITED) gives zero integral of \(|v|\) over the preimage of any null Borel set. This preimage has zero length. Average over time and use stationarity.

**PROVED** The paper periodizes \(t e^{-t}1_{t\ge0}\) with periods \(\log p\) and weights \((p-1)/p^2\) on the Haar closure of the time orbit. The operator \((\partial+1)^2\) leaves only weighted seam atoms. Expected local variation is summable by \(\sum_p1/(p\log p)<\infty\), and the first summand is bounded below by a positive constant.

## Limits

Singular forcing alone admits the zero solution. The conclusion gives no bounded density or mixing rate. I did not independently establish convergence in law from the arithmetic model.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED no use for the gap. A smooth one-point law is compatible with constant long-distance correlations.
