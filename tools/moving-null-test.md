---
name: Low-frequency correction of a moving null test
does: Keep a band-limited test while reducing conservative forcing to the high frequencies of the change of frame.
use_when: A transported divergence constraint cancels several forces together but using the full transport destroys frequency localization.
kind: multiscale
field: Viscous free-boundary fluids
status: proved
checked: Codex checked the change of test, cutoff loss and endpoint signs by hand.
source: https://arxiv.org/pdf/2612.37244 §9, Lemma 9.1 and (9.6)–(9.11), PDF pp. 124–125
found: 2026-12-29
---

## Statement

PROVED in the paper's weighted setting. Here is the smooth sufficient version. On a ball with depth $d$ to the boundary let $R\ge0$ be smooth in the interior, $R=O(d^{m-1})$, $m>1$. Let a smooth vector $y$ satisfy $\operatorname{div}(Ry)=0$. Assume $b>0$, $F$ invertible and smooth up to the boundary and
\[
 G[v]=\int R b(F^{-1}v)\cdot\nabla U
\]
for a smooth scalar $U$. Put $T_s=F_s/b$ for a smooth reference matrix, $c=T_s-F/b$, and let $S$ cut off angular frequencies below $\eta n$. Then $q=T_s y-(Sc)y$ satisfies $G[q]=G[((I-S)c)y]$. If $y$ has simultaneous rotation degrees $[an,b_1n]$, $0<\eta<a$, and $T_s$ is equivariant, then $q$ has degrees in $[(a-\eta)n,(b_1+\eta)n]$ for a cutoff supported through $\eta n$. The matrix action rotates both indices.

## Why it works

CHECKED. $G[Fy/b]=\int Ry\cdot\nabla U=0$. A cutoff on depths $[\epsilon,2\epsilon]$ loses $1/\epsilon$ against volume $O(\epsilon)$ and weight $O(\epsilon^{m-1})$. Subtract the exact null test before localizing. Angular tensor products add at most $\eta n$ to either band edge. If $T_s,y$ are time independent and $w=(Sc)y$, acceleration contributes $-\int(\dot W,q)=-[(W,q)]-\int(W,\dot w)$. Both endpoints matter. The paper packs pressure, gravity and rotation into $U$.

## Limits

One still needs high-frequency bounds for $c$ and control of the time derivative of the correction. The smooth version omits the paper's low-regularity domain work. I did not verify its continuation argument or optimal decay theorem.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED. Untested for a localized gauge Ward identity. Replace the exact infinitesimal gauge orbit test by its low-frequency frame correction. First compute the divergence term of the resulting field-dependent change of variables. An unsuppressed Jacobian or a commutator of the same order as the target defeats it.
