---
name: Parity-dependent lattice limits of adaptive Hermite quadrature
does: Diagnose false optima when a vanishing mode curvature offsets increasing quadrature order.
use_when: The curvature in an adaptive integration rule is not uniformly bounded below over fitted parameters.
kind: counterexample
field: Likelihood asymptotics
status: proved
checked: Codex checked the central spacing, normalizing coefficient, parity and overshoot argument for smooth rapidly decreasing densities.
source: https://arxiv.org/pdf/2612.37282 §§2–3, Theorems 1–3 and Lemma 1, PDF pp. 2–5
found: 2026-12-29
---

## Statement

PROVED. On a nontrivial compact parameter interval let $g_\theta(z)>0$ be jointly continuous, bounded by $Ce^{-cz^2}$ with $c>0$, with a continuous global mode $a_\theta$. Assume $H_\theta=-(\log g_\theta)''(a_\theta)$ exists, is continuous and positive except at one zero $\theta_c$. For the order-$r$ **standard normal** Gauss–Hermite nodes and probability weights, put
\[
 Q_r(\theta,B)=\sqrt{2\pi/B}\sum_j w_j e^{x_j^2/2}g_\theta(a_\theta+x_j/\sqrt B).
\]
Along one parity with $\theta_r\to\theta_c$, $B_r\to0^+$, $rB_r\to t\in(0,\infty)$, the limit is
\[
 L_\delta(t)=d\sum_{k\in\mathbb Z}g_{\theta_c}(a_{\theta_c}+(k+\delta)d),
 \quad d=\pi/\sqrt t,\quad \delta=0\text{ odd},\ \delta=1/2\text{ even}.
\]
At $t=\infty$ it is the integral. At $t=0$ it is infinite for odd and zero for even orders. For $b_r\downarrow0$ the adaptive rule $B=H_\theta$ converges uniformly on $H_\theta\ge b_r$ iff $rb_r\to\infty$. Even orders can overshoot the integral near the flat mode.

## Why it works

CHECKED. For normalized probabilists' Hermite $h_r$, $y=e^{-x^2/4}h_r$ solves $y''+(r+1/2-x^2/4)y=0$. In $[-1,1]$ the phase speed is $\sqrt r(1+O(1/r))$. At a zero $w_j e^{x_j^2/2}=1/y'(x_j)^2\sim\sqrt{\pi/(2r)}$ by the oscillator energy and Stirling at zero. The rescaled mesh and mass thus agree. Gaussian decay controls the tails. A central node survives only for odd orders.

For the even rule let $G$ be the even part around the flat mode, $I=\int G$ and $U(s)=L_{1/2}(\pi^2s^2)$. Poisson summation against $s^2e^{-s^2/(2R^2)}$ on the positive axis expresses the weighted integral of $U-I$ as a sum of $-(-1)^k/(4\pi^2 k^3)$ times the second derivative at zero of $G$ smoothed with Gaussian standard deviation $1/(2\pi k R)$, $k\ge1$. It tends to zero by flatness. Since $U(0+)=0<I$, some overshoot is necessary.

## Limits

This is a resolution threshold in fixed coordinates. Inconsistency of a maximizer also requires comparing the log overshoot to the population likelihood loss. I checked the transform argument for Schwartz functions only. The paper points to supplementary justification at lower regularity, which I did not verify.

## Tried on

- Yang–Mills (2026-12-29) · ARGUED. Open as a veto on saddle-based estimates of the two torus integrals. Check the smallest retained curvature times the rule order, separately by parity, after gauge fixing. An order-one product leaves a lattice error. Passing the test alone gives no volume-uniform precision guarantee.
