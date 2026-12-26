---
name: A regularized covariance square for collective modes
does: Bounds the many-rotor ground energy by a two-moment variational problem with an explicit finite-size loss.
use_when: A collective observable has a configuration-dependent gradient Gram matrix close to singularity.
kind: bound
field: Bosonic rotors
status: proved
checked: CHECKED by Codex by differentiating the square, bounding the resolvent derivative and optimizing the reserve.
source: https://hexagonmath.org/2612.08189v1, §§1–3, Microscopic crossover bracket and A covariance-dependent lower square
found: 2026-12-26
---

## Statement

PROVED. On $(\mathbb R/2\pi\mathbb Z)^N$, $N\ge1$, use normalized Haar measure. Write $\rho_k=\sum_j e^{ik\theta_j}$, $m_k=\rho_k/N$. Let $e_N$ be the infimum on normalized symmetric $H^1$ amplitudes for
\[
H=-\lambda^2\Delta/(2N)+|\rho_1|^2/2+\lambda(\sigma|m_2|^2/8+\tau|m_4|^2/32+\gamma|m_3|^2).
\]
For $\sigma,\tau,\gamma\ge0$, $0<\lambda\le\sqrt N/8$,
\[
e_N/\lambda\ \ge\ \min_{0\le x\le1}\left\{
\tfrac12\sqrt{1+\sqrt{1-x}}+\sigma x/8+
\tau(2x-1)_+^2/32\right\}
-\tfrac32(\lambda/N^2)^{1/9}.
\]

## Why it works

Let $S$ be the real two-vector of $\rho_1$, $d_j=\partial_j S$, $A=\sum_j d_jd_j^\top/N$, $B=(A+\eta I)^{-1/2}$. Complete the gradient square with $q_j=d_j^\top BS/\lambda$. CHECKED the divergence and $|q|^2$ leave
\[
\frac\lambda2\mathrm{tr}(BA)+\frac\eta2 S^\top B^2 S
-\frac\lambda{2N}S^\top BS+
\frac\lambda{2N}\sum_j d_j^\top(\partial_j B)S.
\]
The resolvent integral gives $\|\partial_jB\|\le 1/(N\eta^{3/2})$ using $\|\partial_j A\|\le2/N$. If $\lambda/N\le\eta^{3/2}/(2(1+\eta))$, absorb the linear derivative loss into $\eta|S|^2/(4(1+\eta))$. After division by $\lambda$ the total cost against half the trace of $\sqrt A$ is bounded by $\sqrt\eta+\lambda(1+\eta)/(4N^2\eta^4)$. Take $\eta=(\lambda/N^2)^{2/9}$. Eigenvalues $(1\pm|m_2|)/2$ give the displayed term, and the variance of $e^{2i\theta}$ gives $|m_4|\ge(2|m_2|^2-1)_+$.

## Limits

This bounds the absolute ground energy. Excitation energies are differences. Dropping the selector needs its sign. The finer iterated-limit hierarchy in §6 is conditional. I did not check the entire Gaussian upper construction.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED worth testing on a gauge-invariant collection of long holonomies after subtracting the vacuum contribution. Differentiate the actual Gram matrix including the derivative of its inverse square root. Reject an estimate if shared links replace the $1/N$ savings by an order-one loss or it retains only the abelian trace. CHECKED the single long SU(2) trace fails this test, since its normalized gradient Gram derivative can reach one at any length. Bounded-overlap block families remain open. See coverage.md.
