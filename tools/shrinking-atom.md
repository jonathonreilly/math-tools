---
name: Scale-dependent atom in a peakedness comparison
does: Certify indefinitely many distributional iterations by checking a worst-scale inequality.
use_when: Each series combination loses a fixed additive amount while the desired scale grows.
kind: multiscale
field: Hierarchical spin glasses
status: proved
checked: CHECKED by Codex — verified the dead-branch count, error monotonicity and endpoint test by hand.
source: https://hexagonmath.org/2612.05717v1 — §6, The bridge and The scale-covariant family, conditions C0–C2
found: 2026-12-22
---

## Statement

PROVED (invariance theorem, with a direct convolution hypothesis replacing C0). Iterate the sum of $n\ge2$ independent pairs of iid inputs via $a\star b=\operatorname{arctanh}(\tanh a\tanh b)$. Start symmetric unimodal (mixtures of centered uniforms allowing zero). Let $F$ be an atomless concave piecewise linear magnitude CDF on $[0,\infty)$ reaching one at $M$. Let concave piecewise linear CDFs $G_m$ dominate the magnitude CDF of a sum of $m$ independent fair-signed minima of two iid $F$ draws. Write $g_m$ for right slopes. Fix $\lambda>1,A,b>0$, $2Ab\le1$. At $0\le t<\lambda M$ put
$$S=F(t/\lambda)-G_n(t),\quad H_0=1,\quad H_m=\max(G_n,G_m+nbg_m)\quad(0<m<n).$$
Assume $S\ge0$ and
$$S/b+(A/\lambda)(1-F(t/\lambda))\ge ng_n+\sum_{k=1}^n {n\choose k}(2A)^k b^{k-1}(H_{n-k}-G_n).$$
If initially $P(|X|\le u)\le Ae+(1-Ae)F(u/L)$ for all $u\ge0$, $e=(\log 2)/(2L)\le b$, this remains true after $i$ steps with $L$ replaced throughout by $L\lambda^i$.

## Why it works

Quantile comparison and $a\star b\ge\min(a,b)-(\log 2)/2$ for nonnegative inputs give a lower comparison by signed truncated minima in units of $L$. Symmetric unimodality permits replacement in sums by integrating a centered interval shifted away from zero. Each branch with an atomic input vanishes and has probability at most $2Ae$. Conditional on $k$ such branches the others suffer shift at most $ne$ in total. Concavity pays the shift by right slopes. CHECKED. Subtract $G_n$ **before** charging the binomial losses. All clipped differences are nonnegative. Replacing $b$ by smaller $e$ decreases the right side and increases $S/e$. The next atom has mass $Ae/\lambda$.

## Limits

This is a sufficient inequality, with no numerical instance certified here. I did not check the separate preservation-of-unimodality integral for the series law or the computer bridge. At $t=0$ atom creation can already exhaust the budget.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED. Open as a design test only. Try a distributional bound for a gauge-invariant block statistic with an exceptional mass decreasing with scale. Check closure under one exact blocking for two input laws sharing that statistic. If adjacent-block dependence changes the output beyond the proposed slack, discard the scalar comparison.
