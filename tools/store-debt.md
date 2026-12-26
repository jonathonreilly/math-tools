---
name: Charging a reflected store for the sensor input still due
does: Eliminate an unbounded internal regulator from a drift estimate by including the latent sensor deficit in the stored mass.
use_when: A regulator feeds a store and a sensor equally and can increase only when the sensor is empty.
kind: bound
field: Reflected fluid networks
status: proved
checked: Codex by hand, last zero argument and reset bound. Lean checked the increment subtraction
source: https://hexagonmath.org/2612.08159v1 §4 Stage 2, first lemma on stores and the case of a store that never empties
found: 2026-12-26
---

## Statement

PROVED, local form. Write $\Delta F=F(t)-F(r)$ on any time interval. Let $s,z\ge0$ be continuous, $E=z-B$ for a continuous $B\ge0$, and $y,v,R,U,Q$ continuous nondecreasing. Suppose the increments satisfy
$$
 \Delta s=\Delta y+\Delta v-D\Delta R,\qquad
 \Delta E=\Delta y-\lambda\Delta R-b(\Delta U-\Delta Q)
$$
with $D,\lambda,b\ge0$. The measures $dy,dv$ are supported where $z=0,s=0$, respectively. The potential $\Psi=s+(-E)_+$ obeys
$$
 \Delta\Psi\le\Delta v-(D-\lambda)\Delta R+b\Delta U,\qquad
 \Delta v\le D\Delta R.
$$
In particular a store that stays positive throughout the reset receives no $\Delta v$ there.

## Why it works

CHECKED. End with $E(t)\le0$ and $\Psi(t)=s(t)-E(t)$. Subtract the increment equations, discarding $-b\Delta Q$, and use $\Psi(r)\ge s(r)-E(r)$. If $E(t)>0$, take the last zero $a$ of $z$, or the left endpoint if none. At a zero $E(a)\le0$, so the first argument works up to $a$. From $a$ onward $y$ is constant by continuity and support. Use $\Psi(t)=s(t)$ and $s(a)\le\Psi(a)$. For the second bound, if $s$ ever vanishes take its last zero and compare $s$ there with its initial nonnegative value. After that zero $v$ stays constant.

PROVED application. Let $B_j=\sum_i w_{ji}s_i\ge0$ be the input read from other stores. If every reset and up signal has increment $L$, the ordinary gates pay at most $(\lambda+b_j)L$ and a gate that stays positive saves $DL$. With weights $\omega_j\ge1$ a single such gate forces total drift at most $-L$ when $D\ge1+\sum_j\omega_j(\lambda+b_j)$. Use the separate ordering argument in the paper when every gate empties.

## Limits

Continuity and the location of regulator increases matter. A store alone omits the future charge from the sensor. Signed inputs with $B<0$ can invalidate the endpoint step. I did not verify all timing inequalities used to clear the full network.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct use seen. Eliminating one field creates later interactions, but there is no identified nonnegative regulator with the required zero-set support and no uniform reset rate.
