---
name: Charge a rare second-frame incidence to information
does: A support condition on dependent samples forces an information cost measured under independent resampling.
use_when: Geometric incidence estimates hold only for independent points while the actual law couples them.
kind: comparison
field: Geometric measure theory
status: proved
checked: Codex checked the conditional noisy version and a chain-rule budget by hand. The cited geometric incidence input is unverified.
source: https://arxiv.org/html/2610.17090v1 §8.2.1 on family 074, two-frame projection argument
found: 2026-12-22
---

## Statement

**CITED** method, **CHECKED** finite version. For finite variables $X,Y,Z$ and every positive-probability cell $z$, let $E_z$ be a relation tested in a second coordinate system, pulled back to pairs $(X,Y)$. Suppose
\[
 \Pr(E_z\mid z)\ge 1-\eta,\qquad
 (P_{X|z}\otimes P_{Y|z})(E_z)\le \exp(-b_z),
 \qquad b_z\ge0,\quad 0\le\eta\le1/2 .
\]
Then $I(X;Y\mid Z)\ge(1-\eta)\mathbb E b_Z-h(\eta)$ in nats, where $h$ is binary entropy. For a sequence $X_1,\ldots,X_m$ use this with $X=X_i$, the same $Y$, and prefix $Z_i=(Z,X_{<i})$. The sum of the resulting bounds is at most $H(Y\mid Z)$. A deterministic function of $Y,Z_i$ can replace $Y$ in each test by data processing.

## Why it works

Map both laws to the incidence bit. For true and product probabilities $p,q$, the binary divergence is $p\log(1/q)+(1-p)\log(1/(1-q))-h(p)$. Drop its second term. The first term costs at least $(1-\eta)b_z$. Average and apply the information chain rule. For exact incidences, a product estimate $\delta^\kappa$ forces $\kappa\log(1/\delta)$ even if the actual geometric samples are strongly dependent.

## Limits

Re-pair within the same conditioning cell with the true conditional marginals. A rare set under volume or under globally shuffled samples is insufficient. Unrelated overlapping cuts cannot simply be added. The nontrivial geometric step is finding a frame with small product incidence.

## Tried on

- Yang–Mills (2026-12-22) — **ARGUED, open.** If a slow invariant is predicted in two separated descriptions, test the matching event after resampling one side within each coarse boundary cell. A shared conserved label can keep the independent hit probability near one. Even a small hit probability requires a separate cutoff-uniform information budget on the retained variable.
- Higher-dimensional Kakeya estimates (2026-12-22) — **ARGUED, untested.** Compare shaded incidences in two transverse projections. If the product law remains concentrated on exceptional slopes the argument gives no gain.
