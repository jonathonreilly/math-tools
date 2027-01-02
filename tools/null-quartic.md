---
name: Fixing a quartic lift by removing its trace
does: Resolve a two-parameter ambiguity invisible on a null quadric by one polynomial trace calculation.
use_when: An identity is available before lifting and its multiples become observable after lifting.
kind: algebraic
field: Scattering amplitudes and conformal correlators
status: conditional
checked: CHECKED by hand both coefficient equations and uniqueness for generic channels. The physical ansatz is assumed.
source: https://arxiv.org/pdf/2612.36756v1 §IV pp. 4–5 equations (26)–(34) and discussion p. 7
found: 2026-12-29
---

## Statement

ARGUED physical selection, CHECKED exact algebraic statement. Let $s+t+u=0$ with $stu\ne0$, over $\mathbb C$. For independent variable pairs $(x_c,y_c)$, $c\in\{s,t,u\}$ (channels indexed separately), put $P_c=x_cy_c$, $Q=\sum cP_c$, $D=\sum c^{-1}\partial_{x_c}\partial_{y_c}$. For constant parameters consider
$$F=-\sum cP_c^2+Q\sum_c\left(\mu_1+\mu_2 c^3/(stu)\right)P_c.$$
Then $DF=0$ identically for generic channel values iff $\mu_1=7/10,\ \mu_2=1/10$. All representatives coincide on $Q=0$. A common scalar denominator independent of the six variables is irrelevant.

## Why it works

PROVED reduction within the paper's pole and crossing ansatz. The diagonal ambiguity has numerator homogeneous quadratic symmetric in the other two channels, hence spanned by $tu,s^2$ for channel $s$. Crossing propagates these two parameters. CHECKED independently. For the quadratic multiplier $R$ of $Q$, $D(QR)=5R+QDR$ by the product rule. Write $e_2=st+su+tu$. Then $c^3=stu-ce_2$ and $DR=(\mu_1-2\mu_2)e_2/(stu)$. The coefficient of $P_c$ in $DF$ is
$$-4+5(\mu_1+\mu_2)+(\mu_1-7\mu_2)ce_2/(stu).$$
Both parts must vanish for generic kinematics. The paper observes that this recovers the parameters selected by the operator product expansion.

## Limits

CHECKED. At $e_2=0$ the second test disappears. [Lean](../work/2026-12-23/b13/Thresholds.lean) checks the final two-equation elimination in nullLift over ordered rings, with axiom report. The differential calculation is by hand. The pole budget is imposed termwise. I did not verify the spectrum assumptions or every correlator. Harmonicity as a universal physical rule remains speculative.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED untested for trace removal in a local invariant ansatz. Test whether adding a multiple of the relation actually changes the blocked observable. An exact group identity preserved by integration leaves no ambiguity to fix.
