---
name: An antisymmetric perturbation paid for by its own signal
does: Separates two resolvents using the area spanned by projected gradients, with a quadratic error bounded by the same area.
use_when: A perturbation must conserve energy and still change a two-time observation.
kind: comparison
field: Stochastic PDE
status: proved
checked: CHECKED by Codex — verified the exact expansion, sign, area identities and constant one half.
source: https://hexagonmath.org/2612.09626v1 §§5–7, projected area, conservative field and resolvent expansion
found: 2026-12-28
---

## Statement

PROVED (algebraic core, given here in real finite dimensions). Let $A+A^*\succeq2(I+D^*D)$, $U$ an orthogonal involution with $UAU=A^*$. Take $g$, $f=Ag$, $a=Dg$, $b=DUg$. For any symmetric contraction $E$ on the range space of $D$, put $x=Ea$, $y=Eb$,
$$H=E(yx^T-xy^T)E/(1+|x|^2+|y|^2),\quad T=D^*HD,\quad R_\lambda=(A-\lambda T)^{-1}.$$
Set $M=(|x|^2|y|^2-(x\cdot y)^2)/(1+|x|^2+|y|^2)$. For every real $\lambda$,
$$|\langle Uf,(R_\lambda-R_0)f\rangle-\lambda M|\le \lambda^2 M/2.$$
The paper applies the same calculation pointwise in gradient space and integrates $M$.

## Why it works

CHECKED. For $B=yx^T-xy^T$ write $J=y^TBx$. Direct multiplication gives $|Bx|^2=|x|^2J$ and $|By|^2=|y|^2J$. Hence $\langle b,Ha\rangle=M$ and $|Ha|^2+|Hb|^2\le M$. Skewness preserves coercivity, which gives $\|DR_\lambda D^*\|\le1$ by testing the inverse equation on its solution. Since $R_\lambda f=g+\lambda R_\lambda Tg$ and $R_\lambda^*Uf=Ug-\lambda R_\lambda^*TUg$, the remaining term is $-\lambda^2\langle TUg,R_\lambda Tg\rangle$. Use the preceding norm bound and arithmetic–geometric mean.

## Limits

Vanishing area gives no separation. For differential operators the form identity and domains must be justified. In the paper the contraction kills the energy normal and the low modes. Antisymmetry removes the Hessian in Gaussian integration by parts. The lower bound on limiting area and replacement by a fixed cylinder test were not independently established here.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. Diagnostic only. A reversible transfer with $U=I$ gives $x=y$ and kills the signal immediately. Modifying the dynamics also changes the question. Failed as a direct gap argument.
