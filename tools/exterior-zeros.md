---
name: Exterior witnesses for a conditioned all-ones event
does: Bound a conditional block success from below using a finite attractive measure even when some observations forbid successes.
use_when: Positive observations have increasing multiplicative likelihoods and negative observations each need a zero.
kind: local-to-global
field: Dependent percolation
status: proved
checked: Codex checked the conditional event inclusion, both directions of monotonicity and the block factor. The numerical table was not replayed.
source: https://doi.org/10.5281/zenodo.25592108 §6, Lemma 6.2 and Theorem 6.3, pp. 8–9
found: 2026-12-28
---

## Statement

**PROVED** in the domino setting. **CHECKED** in this finite formulation. Take independent Bernoulli($b$) bits on a finite set, $0<b<1$. For candidate past tests on sets $S_i$ write $A_i$ for all ones on $S_i$. A positive-probability history has likelihood proportional to a product over disjoint index sets of positive factors $f_i=a_i+(1-a_i)1_{A_i}$, $0<a_i\le1$, and veto factors $1-1_{A_i}$. The other tests contribute constants. Fix a target $T$. Choose $R$ containing $T$ and all $S_i$ meeting $T$. On $R$ tilt the product measure by **all** candidate $f_i$ with $S_i\cap R\ne\varnothing$, setting exterior bits to one. Call the resulting probability $\mu_R$. Let $Q_+$ demand a zero in each $S_i\setminus T$ for all candidates meeting $T$. Then
$$
 \Pr(T\text{ all ones}\mid\text{history})\ge b^{|T|}\mu_R(Q_+).
$$

## Why it works

**CHECKED.** Keep only actual positive factors to obtain $\mu$. Each factor is log-supermodular (if neither argument is full the join can only help), so **CITED** FKG applies. Let $E$ enforce all vetoes. Require instead $Q$ giving an external zero for each veto touching $T$, together with all disjoint vetoes $E'$. Now $Q\cap E'=Q\cap E$ depends only on the exterior. Under $\mu$ the conditional all-ones mass is at least $b^{|T|}$ since all tilts increase. Divide by $\mu(E)$ and use positive association of the decreasing events $Q,E$. Finally $Q_+\subseteq Q$. Adding missing increasing factors then pinning the exterior high can only decrease $\Pr(Q_+)$.

## Limits

**CHECKED.** If a candidate lies entirely in $T$ the certificate is zero. Applying FKG directly after adding vetoes is unjustified. **PROVED** for the paper's domino with five target bits and $a_i=a$ this gives $\epsilon=b^5\mu_R(Q_+)$. The sufficient inequality is $a(1-a)\epsilon>1-2a$ for $0<a<1/2$, since the upgrade moves mass from left-only to full. The planar comparison uses a **CITED** hyperlattice theorem.

## Tried on

- Yang–Mills (2026-12-28) · **ARGUED, untested.** Try to preserve good-block probability after exposing failed neighbours. First test the positive history likelihood on two incomparable bit configurations for the lattice inequality. No attractive binary reduction for Wilson links is assumed.
- Dependent planar percolation (2026-12-28) · **PROVED** application above. Enlarging the halo can lower the cost of pinning its exterior.
