---
name: Gaussian potential decrease along an independent subgradient
does: Lower-bound the drop from a sampled rank-one precision update by the cube of Gaussian alignment.
use_when: The maximizer of a random objective supplies the direction used to shrink the next covariance.
kind: bound
field: Probability and online learning
status: proved
checked: CHECKED by scan author by differentiating the density mixture, tracing the regularized inverse and summing the drift.
source: https://arxiv.org/pdf/2612.40460v1 Appendix A.3–4, Lemmas 3–4, pp. 24–26
found: 2026-12-26
---

## Statement

PROVED. For a convex 1-Lipschitz $f:\mathbb R^d\to\mathbb R$, $d\ge1$, take any measurable subgradient $v$, independent standard Gaussians $G,G'$, $u=v(G')$, $\gamma=E[G\cdot v(G)]$. Then $\gamma\ge0$ and
\[
 E[f(G)-f((I+uu^T)^{-1/2}G)]\ \ge\ {\gamma^3\over80d^2}.
\]
In particular fix $V_1\succeq I$, $h\in\mathbb R^d,\eta>0$ and a nonempty compact action set in the Euclidean unit ball. At step $i$ draw $g_i$ conditionally $N(0,V_i^{-1})$, choose a measurable maximizer $X_i$ of $(h+\eta g_i)\cdot x$ and add $X_iX_i^T$ to $V_i$. Then $\sum_{i\le m}E[g_i\cdot X_i]\le8\sqrt{10}\,d\sqrt m$.

## Why it works

PROVED. Smooth $f$, write $H$ for its Hessian and $M=Euu^T$. For $\gamma>0$ set $\lambda=(\gamma/d)^2$, $B=(M+\lambda I)^{-1}$, $w=Bu$, $Q=1+(u^TG)^2$. Interpolating precision $I+suu^T$ and integrating by parts gives drop $D\ge 2^{-5/2}E[u^TH(G)u/Q]$ after changing the Gaussian density back. Indeed $\int_0^1 e^{-sa}ds\ge1/(1+a)$.

CHECKED. In an eigenbasis of $M$, $(EH)_{ii}=E[v_i(G)G_i]\le\sqrt{\mu_i}$. The trace lost in $E[u^THw]$ is at most $\sum\lambda\sqrt{\mu_i}/(\mu_i+\lambda)\le\gamma/2$. Cauchy in the Hessian metric yields $\gamma^2/4\le2^{5/2}D\,E[Qw^THw]$. Integrating by parts in $w$ gives the last expectation at most $(3+\sqrt{15})E[\|w\|\sqrt{w^TMw}]\le7d/(2\sqrt\lambda)$ by the Gaussian sixth moment and the two matrix traces. Thus $14\cdot2^{5/2}<80$ suffices. Mollification works by a.e. differentiability and dominated convergence.

Apply this to the support function at $h/\eta+V_i^{-1/2}G$ minus its value at $h/\eta$. Its expected value $D_i$ lies between zero and $y_i=E[g_i\cdot X_i]$, and $D_i-D_{i+1}\ge y_i^3/(80d^2)$. For $y_i\ge s$ charge $y_i$ to $80d^2\int_{D_{i+1}}^{D_i}\max(s,x)^{-2}dx$. The total is at most $ms+160d^2/s$, optimized at $s=\sqrt{160}d/\sqrt m$.

## Limits

Keeping the objective center fixed is essential for telescoping. The fresh Gaussian must be independent of the update. The ambient dimension loss is real in the estimate. The full regret proof and restart analysis were not audited.

## Tried on

- Yang–Mills (2026-12-26), ARGUED, untested. Apply to a supremum of finitely many normalized boundary responses in Gaussian coordinates. First check that the rank-one update is the actual conditioning operation and that the responses live in a bounded effective dimension. The displayed $d^2$ kills a direct use on all boundary links. No mechanism selecting SU(2) is supplied.
