---
name: A rational finite-horizon projective contraction
does: Turn a cross-ratio bound into a column error estimate with no logarithms or extracted roots.
use_when: Exact arithmetic is needed for a prescribed number of alternating normalizations.
kind: bound
field: Matrix scaling
status: proved
checked: CHECKED by Codex by two-point extremization, with the cleared polynomial identities kernel-checked in Lean
source: https://hexagonmath.org/2612.07142v1 §3, weighted ratio lemma and finite-horizon theorem
found: 2026-12-26
---

## Statement

PROVED. On a strictly positive square matrix over an ordered field assume \(M_{ij}M_{kl}\le\kappa^2 M_{il}M_{kj}\) for all indices, \(\kappa\ge1\). After \(t\ge1\) full column-then-row normalizations every column sum is at most
\[
 \left(\frac{1+\eta}{1-\eta}\right)^2,\qquad
 \eta=\left(\frac{\kappa-1}{\kappa+1}\right)^{2t-1}.
\]

## Why it works

CHECKED. For positive averaging weights with total one and variables \(1\le X\le\kappa^2,\ 1\le Y\le s^2\), the ratio \(E(XY)/(EX\,EY)\) is bounded by \(((1+\kappa s)/(\kappa+s))^2\). Split each point independently to the two endpoints preserving the three moments. Move discordant mass to concordant pairs preserving both marginals, increasing the product. If upper endpoint probabilities differ, decrease the larger to match the smaller. The ratio increases because on the excess segment the other factor is one, and the ratio of the product mean to that variable's mean is at least one. With common probability \(p\) the claim reduces after clearing denominators to
\[
(\kappa^2-1)(s^2-1)(1-(1+\kappa s)p)^2\ge0.
\]
Constant cases are immediate.

Use one row normalized to mass one as the baseline weights. Take \(X\) to be the row likelihood ratio scaled by its minimum and \(Y\) the column multiplier scaled by its minimum. This bounds the ratio of the two row means of that multiplier. Cross-ratios survive diagonal scaling.

Start with the first row normalization of the column-stochastic matrix. Each pair of columns consists of probability vectors. Their coordinatewise likelihood ratio has average one under the denominator law, so its minimum is at most one and its maximum is at most \(\kappa^2\). Their averages of arbitrary positive row multipliers therefore have ratio at most \(\kappa^2\). This supplies the first full step. Each further half-step replaces \(s\) by \((1+\kappa s)/(\kappa+s)\). Its Cayley transform \((s-1)/(s+1)\) multiplies by \((\kappa-1)/(\kappa+1)\). After \(2t-2\) more steps use mean column sum one. [Scaling.lean](../work/Scaling.lean) checks the cleared polynomial identities for the common high mass and the transform. See the [kernel log](../work/Scaling.log).

## Limits

CHECKED correction to the transition prose in §3. A column-stochastic matrix with identical columns \((1-\epsilon,\epsilon)^T\) has \(\kappa=1\) and arbitrarily uneven row sums. Start the bound after the first **full** step. The theorem survives. I did not replay the cited formalization.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. Worst-case cross-ratios of a concentrated kernel can explode. Even \(e^{\beta\cos(x-y)}\) on the circle has ratio \(e^{4\beta}\) at opposite points. This alone has no cutoff-uniform gap use.
