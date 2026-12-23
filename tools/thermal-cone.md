---
name: Thermal transition tails from imaginary displacement
does: Convert the width of a positive exponential moment into suppression below a cone.
use_when: Separate continuation arguments provide different strip widths at finite circumference.
kind: bound
field: Mathematical physics
status: conditional
checked: none
source: [Circumference](https://github.com/nazeeh111/yang-mills-existence-mass-gap/blob/2b6a78ae7c14ed9453af5314aa8ee58ddef250be/paper/circumference.tex) §§1 and transitions, [thermal cone](https://github.com/nazeeh111/yang-mills-existence-mass-gap/blob/2b6a78ae7c14ed9453af5314aa8ee58ddef250be/paper/thermal-cone.tex) §1 main bounds [2026-12-19 L464](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-19-astra63.md#L464)
found: 2026-12-19
---

## Statement

Let $\mu_L$ be a positive transition measure on energy difference $\Delta$ and momentum difference $p$. Suppose $\int e^{-t\Delta\pm yp}d\mu_L\le C$ for both signs and $0<y\le Y(t)-D_L$, $0<t\le L/2$. Then $\mu_L\{ |p|\ge p_0,\Delta\le g\}\le2C e^{tg-(Y(t)-D_L)p_0}$ and for $Y(t)\le t$, $\mu_L\{|p|\le p_1,\Delta\le|p|-\epsilon\}\le2C e^{-t\epsilon+(t-Y(t)+D_L)p_1}$ whenever the strip has positive width.

## Why it works

Split by sign and bound the integrand from below on the event. For the diagonal strip $Y(t)=L\operatorname{arsinh}(\sin(\pi t/L))/\pi$ optimize in $t/L$. The rate function $\max_{0\le a\le1/2}[\operatorname{arsinh}(\sin\pi a)/\pi-va]$ is asymptotic to $2(1-v)^{3/2}/(3\pi)$ at $v\uparrow1$. Repeating a padded kernel on longer cylinders can instead reach the smaller empty gap using higher alternating traces.

## Limits

A larger two-point strip does not follow from compact transfers. The circumference argument requires higher moments on common systems. Verify tilted mass bounds before cutoff passage.

## Tried on

- Yang–Mills mass gap (2026-12-19): Open. The cone through zero permits soft modes. A fixed positive improvement is missing even with the sharper strip.
