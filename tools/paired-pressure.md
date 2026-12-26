---
name: Paired pressure averages against a one-sided field gradient
does: Turn local mass control and a one-sided derivative into a negative drift uniform in time.
use_when: A primitive contains a pressure with a good sign off the point of interest and an uncontrolled electric field.
kind: bound
field: Compressible flow
status: proved
checked: Codex derived the constants in this sufficient version of the averaging step.
source: https://arxiv.org/abs/2612.40141 pp. 110–112, (4.5)–(4.12)
found: 2026-12-26
---

## Statement

PROVED mechanism, CHECKED sufficient form. On $[s,t]\times[x-h,x+h]$, $0<h<1$, write $T=t-s$, $p=R\theta/v$, $R,v,\theta>0$ and
\[
W=\Delta K(v)+\int_s^t(b-p)\,dl,\quad W'=w+q\int_s^t E\,dl.
\]
Here $\Delta$ is endpoint difference, prime is spatial derivative, $q\ge0$. Assume sufficient smoothness, $\|w\|_2\le B$, $E'\ge-F$, $\int_s^t\|b\|_\infty\le B+\nu T$, $\int_{x-h}^{x+h}v(l,y)dy\le M$ at all times and $\theta\ge m>0$ throughout the interval in space except at times of total length $\le J$. Suppose $I\subset[h/2,h]$ has measure at least $h/4$ and $\Delta K(v)(x\pm a)\le A_h$ for $a\in I$. Put $c=Rm/(4M)$. Then
\[
\Delta K(v)(x)\le A_h+3B+chJ-(ch-2\nu-qFh^2/2)T+\int_s^t p(l,x)\,dl .
\]

## Why it works

CHECKED. Subtract $2W(x)$ from $W(x+a)+W(x-a)$. The $w$ integrals cost at most $2B\sqrt h$. The remaining integral involves $E(x+y)-E(x-y)\ge-2Fy$, losing at most $qFh^2 T$. Average over the same endpoint-good set $I$ on both sides. Each good time contributes average pressure at least $Rm|I|/M$ by Cauchy–Schwarz. Dividing by two and moving the central error gives the claim. Choose $h$ first, then $\nu$. The paper finds $I$ by discarding large endpoint log volumes, then takes a last crossing below a running maximum on each small-dissipation time interval.

## Limits

The endpoint cost may explode as $h$ shrinks. An $O(h)$ field error need not lose to the pressure gain. Closing the central pressure term needs a separate temperature bound. I did not check the global continuation or large-doping examples.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct use. In a proposed interpolation over couplings one would need a signed difference of neighboring pressures with a uniform lower bound of order $h$ after volume cancellation. The one-sided gradient alone is compatible with zero drift.
