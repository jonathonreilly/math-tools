---
name: Pareto randomization of an exact penalty
does: Recover a penalized minimum as the expected unpenalized cost at a random larger penalty.
use_when: One can optimize at any price but only the base cost is charged in the final construction.
kind: comparison
field: Online optimization
status: proved
checked: CHECKED the identity by integrating the value function and retaining the terminal slope.
source: https://arxiv.org/pdf/2612.40366v1 Lemma 3.3 and §3.1, (16)–(19), pp. 9–10
found: 2026-12-26
---

## Statement

**PROVED** for prize-collecting tours. Let a nonempty finite set of choices have nonnegative finite costs $C_i,P_i$ and at least one $P_i=0$. Write $F(t)=\min_i(C_i+tP_i)$ and choose any fixed tie rule for $i(t)$. For $b>0$, $U$ uniform on $(0,1)$, $\Lambda=b/U$,
\[
 \mathbb E C_{i(\Lambda)}=F(b),\qquad
 \mathbb E(2/\Lambda)=1/b.
\]
The paper uses $b\ge1$. **CHECKED** the formula above for all positive $b$. If $\min_iP_i=p_*>0$ the first right side is $F(b)-bp_*$.

## Why it works

**PROVED.** At each switch $t$, continuity gives $\Delta C=-t\Delta P$. Multiplication by $\Pr(\Lambda\ge t)=b/t$ telescopes the penalties. **CHECKED** alternatively, $C_{i(t)}=F(t)-tF'(t)$ a.e. Integrating against $b/t^2$ gives $-b[F(t)/t]_b^\infty$. This proof also works for locally absolutely continuous $F$ with an integrable intercept and the stated limiting slope.

## Limits

A multiplicative approximation to $F$ need not reproduce the intercept. The price has infinite mean. For a finite cap $T\ge b$, the integral stops at $F(b)-bF(T)/T$ before accounting for any atom at $T$.

## Tried on

- **ARGUED — Yang–Mills (2026-12-26).** For a fixed box apply the continuous identity to $F(t)=-\log Z(t)$. Its intercept is the relative entropy of the tilted law against Haar and $F(t)/t\to0$ by positive mass near the identity. The desired sign requires cancellation between two extensive entropies at the same random price. Estimating each separately fails immediately. No selective bound follows.
