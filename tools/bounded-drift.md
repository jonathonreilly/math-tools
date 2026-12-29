---
name: Uniform entrance by compressing an exponential drift
does: Obtain a lower bound for a positive eigenfunction without estimating it at a collision boundary.
use_when: A logarithmic repulsion potential diverges at the boundary and drives the process sharply inward.
kind: bound
field: Diffusions and multiple SLE
status: proved
checked: CHECKED the concave transform, time average and stopping direction (assistant)
source: https://hexagonmath.org/pdf/2612.07428v1 Lemma 7, (8), pp. 7–8
found: 2026-12-26
---

## Statement

PROVED in the diffusion argument. Let a nonexplosive diffusion with generator $L$ admit $F\ge0$ of class $C^2$ with $LF\le C-ce^{aF}$ for $C\ge c>0,\ a>0$. Suppose $g>0$ is continuous, $e^{-\lambda t}g(X_t)$ is a nonnegative local martingale for $\lambda\ge0$, and $m=\inf_{F\le a^{-1}\log(4C/c)}g>0$. Then
$$\inf_x g(x)\ge e^{-2\lambda/(ac)}\,\frac{c}{4C}\,m.$$
It is enough that the sublevel set be compact modulo symmetries preserving $g$.

## Why it works

CHECKED. For $w=(1-e^{-aF})/a$, concavity gives $Lw\le Ce^{-aF}-c$. Localize, integrate and remove stopping by boundedness of $w$ and the upper bound. At $T=2/(ac)$ the time average of $E_x e^{-aF(X_t)}$ is at least $c/(2C)$. At some deterministic time depending on $x$ the sublevel probability is at least $c/(4C)$. Use the supermartingale inequality at that time. PROVED in the paper for a circular Dyson diffusion, with $F$ the negative log product of half-angle sine distances.

## Limits

This bounds a ratio of partition functions in Lemma 7. The paper's FK exponent conclusion also uses a disputed convergence input (§1.3). I did not check the SLE partition-function equations or that input.

## Tried on

- Yang–Mills mass gap (2026-12-26) · ARGUED · Untested. For a normalized positive transfer eigenfunction on coarse boundary variables, try a repulsion functional near singular orbit types. Kill the idea if $C/c$ grows with the number of links or if the sublevel minimum already requires uniform mixing. No gap follows from positivity alone.
