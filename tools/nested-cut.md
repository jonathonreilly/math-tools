---
name: Two nested projections for inverse truncation error
does: Recover an extra decay power for low labels by paying a weaker truncation loss only in an intermediate band.
use_when: The inverse is stable on prefixes but omitted frequencies feed neighboring outputs more strongly than low outputs.
kind: multiscale
field: Galerkin approximation
status: proved
checked: Codex checked both inversions and the intermediate Lipschitz cost
source: https://hexagonmath.org/2612.08376v1 Lemma 10.3, equation (10.12) and following argument, p. 36
found: 2026-12-26
---

## Statement

PROVED method, CHECKED abstract bound. Let $P_l\le P_m$ be nested orthogonal projections, $l=\lfloor m/2\rfloor\ge1$, and $F,G$ two maps on a Hilbert ball about zero. For $r=l,m$ define $F_r(u)=P_r F(u)$ on the projected ball and assume $\|u-v\|\le K\|F_r(u)-F_r(v)\|$. For $x,y$ in the ball with $P_mF(x)=P_m G(y)$ suppose
\[
 \|P_m(F(P_mx)-F(P_my))\|\le a,\qquad
 \|P_l(F(P_mx)-F(P_my))\|\le b .
\]
If $H(u)=P_l(F(u)-F(P_lu))$ is $L$-Lipschitz on the $m$-prefix ball, then $\|P_l(x-y)\|\le Kb+K^2La$.

## Why it works

CHECKED. First invert at $m$ to pay $Ka$ for all prefix labels. Subtract the difference of $H$ at those two prefixes at cost $LKa$. Invert the remaining difference at $l$. For $a=O(m^{-2h-1}), b=O(m^{-2h-2}), L=O(m^{-1})$, bounded $K$, both terms now have order $m^{-2h-2}$.

PROVED source mechanism. For decay rates proportional to $j^2$, backward integration of a discarded mode at the neighboring edge gains $1/(m^2-(m-1)^2)$, while below half the cutoff it gains $O(m^{-2})$. The proof applies these estimates before converting weak norms to strong norms.

## Limits

The Lipschitz bound is for the difference map, including variation in the lower coordinates. The two residual bounds must include model mismatch and both discarded tails. I did not audit uniform constants in the earlier nonlinear chart estimates.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, worth testing for inversion of a projected block map. Estimate the derivative of discarded-to-retained feedback and the error below half the cutoff separately. Reject if $K$ diverges or the high-high to low interaction already costs $a$ on the inner band. A cutoff-uniform Wilson version is open.
