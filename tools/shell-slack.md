---
name: Concavity slack across dyadic mass levels
does: Reserve a quantitative transverse budget when an axial sum saturates on whole levels.
use_when: A subset selects fractions of many scales and the cost is a concave power of total mass.
kind: bound
field: Geometric optimization
status: proved
checked: Curvature and large-level split by hand (Codex)
source: https://hexagonmath.org/2612.08064v1 §3, Lemma 3.1, pp. 3–4
found: 2026-12-26
---

## Statement

PROVED. Let $1/2<p<1$, $x_r=2^{-r}$, $1\le r\le M$, $T_r=\sum_{i=r}^M x_i$, $T_{M+1}=0$. Choose $\phi_r\in[0,1]$, $\psi_r=\min(\phi_r,1-\phi_r)$. Set $\Phi=\sum x_r\phi_r$, $P=\sum (T_r^p-T_{r+1}^p)\phi_r$. With $\delta=p(1-p)2^{p-4}$, $A>2$ such that $A^{p-1}\le p/2$, one has
\[
 \Phi^p-P\ge\delta\sum x_r^p\psi_r,\qquad
 \Phi^{2p}-P^2\ge\frac{(\sum x_r\psi_r)^{2p}}{2/p+A^{1-p}/\delta}.
\]

## Why it works

CHECKED. Integrate $pt^{p-1}$ over the leftmost fraction of each interval $[T_{r+1},T_r]$. Rearrangement bounds the total by $\Phi^p$. Since $T_{r+1}/x_r\le1$, the interpolation gain follows from $-(t^p)''\ge p(1-p)2^{p-2}$ on $(0,2]$ and $\phi(1-\phi)\ge\psi/2$. On levels $x_r>A\Phi$ of selected mass $Y$ the axial sum is at most $(A\Phi)^{p-1}Y$, and elsewhere at most $(\Phi-Y)^p$. Hence the deficit pays $(p/2)\Phi^{p-1}Y$. Use the first inequality on smaller levels, then $\sum x_r\psi_r\le\Phi$ and $2p>1$. Zero mass is immediate.

## Limits

Complete levels incur no guaranteed slack. The curvature constant goes to zero as $p\to1$. I did not check the subsequent probabilistic vector choices.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No use seen without an aligned scalar term telescoping across levels and an orthogonal residual. Absolute sums of Wilson amplitudes have neither property automatically.
