---
name: Connected supports with disconnected activation sites
does: Rewrites conditional Mayer coefficients as fixed functions of which activation sets the bad region hits.
use_when: Two separated bad cells couple through an intervening good variable, invalidating factorization over bad components.
kind: algebraic
field: Polymer expansions
status: proved
checked: Codex checked both finite sums, the entropy factor and a two-endpoint counterexample. No kernel replay of the gas estimates.
source: https://github.com/scottnarmstrong/balaban-lean/blob/493e9eb97292ebf6070c1c217a09bcf1adc23857/Balaban/Green/FinalLargeAggregateIdentity.lean#L29-L82, FinalLargeLinkedMayer.lean and FinalLargeActivation.lean. See docs/BLOCKERS.md §5, 17 October updates.
found: 2026-12-22
---

## Statement

**PROVED** Let $B,T$ be finite, $\mu$ a product of probability laws on coordinates indexed by $B$, and $H_t$ bounded measurable complex functions with nonempty supports $F_t\subset B$ and activating sites $a_t\in F_t$. For selected sites $Z$ include $H_t$ only if $a_t\in Z$. Expand the exponential of their sum. For nonempty $Y\subset B$ take the Mayer activity $K_Z(Y)$, the sum over nonempty sets $C$ of included terms connected by overlapping supports and with $\bigcup_{t\in C} F_t=Y$, of
\[
 w(C)=\int\prod_{t\in C}(e^{H_t}-1)\,d\mu .
\]
Write $\mathcal C(Y)$ for the same cluster list ignoring activation and $A_C=\{a_t:t\in C\}$. Then
\[
 K_Z(Y)=\sum_{\substack{S\subseteq Y\\ S\cap Z\ne\emptyset}}
 (-1)^{|S|+1}\sum_{\substack{C\in\mathcal C(Y)\\ S\subseteq A_C}}w(C).
\]
The coefficients are fixed independently of $Z$. Where each original support is connected in a spatial graph, so is $Y$. No such condition applies to $S$.

## Why it works

**CHECKED** Replace $1_{A_C\subset Z}$ by $\sum_{S\subseteq A_C}(-1)^{|S|+1}1_{S\cap Z\ne\emptyset}$, obtained by subtracting the sum on $A_C\setminus Z$ from that on $A_C$. Swap the two sums. The absolute cost per cluster is at most $(2^{|A_C|}-1)|w(C)|$.

**CHECKED · countertest.** On a three-site line take a symmetric random sign $X$ at the middle, potential $tX$ on each adjacent pair activated by its outer endpoint. Either endpoint gives expectation $\cosh t$, both give $\cosh(2t)$, larger than $\cosh^2 t$ for real $t\ne0$. A good middle site can transmit the interaction. The two-edge cluster has a connected three-site support and disconnected activation.

## Limits

**CHECKED** A coefficient for one support sums all clusters with that support. Controlling a single cluster cannot replace that sum. The transform trades a combinatorial factor for independence of the selected set. It supplies no physical convergence bound.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), open.** Test a pair of held regions separated by one integrated block. If their mixed response is nonzero, allow disconnected activating sites and charge the full connecting support. Check whether the price after the factor $2^{|A_C|}$ remains summable in block units.
- **ARGUED · Low-temperature O(N) expansion (2026-12-22), worked at the combinatorial step.** Operator and flow identifications remain in the upstream project.
