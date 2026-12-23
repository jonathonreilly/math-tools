---
name: Smooth localized writes at nested scales
does: Realize infinitely many tiny displacements by a divergence-free field with a rapidly decaying smooth residual force.
use_when: A trajectory must change at arbitrarily late times while every fixed derivative of the forcing decays rapidly.
kind: construction
field: Fluid dynamics
status: conditional
checked: Codex constructed a one-particle pulse and verified all derivative and mean conditions. The computation simulation was not checked.
source: https://arxiv.org/html/2610.17090v1 §9.4.8 on family 376, nested scale construction
found: 2026-12-22
---

## Statement

**CITED** scale idea, **CHECKED** local model. On the unit three-torus let $x_{n+1}=x_n+d_n$ modulo periods, $n\ge1$. Choose $0<r_n<1/8$, $|d_n|<r_n/4$ with $n^M |d_n|r_n^{-k}\to0$ for all fixed nonnegative integers $k,M$. For every $\nu>0$ there is a smooth divergence-free, mean-zero velocity $U$, zero up to time one, carrying the particle from $x_n$ at time $n$ to $x_{n+1}$ at $n+1$. On that interval it is supported in the radius-$r_n$ ball at $x_n$. It solves forced Navier–Stokes with zero pressure and smooth mean-zero force all of whose fixed space-time derivatives decay faster than every power of time.

## Why it works

Take a smooth unit-integral nonnegative pulse $b$ compactly supported in $(0,1)$ and a smooth cutoff $\chi$ supported in the unit ball and one on the half ball. On the interval use coordinates $z=x-x_n$ in the local chart and set
\[
 U(t,x)=\tfrac12 b(t-n)\operatorname{curl}_z
 \left[\chi(z/r_n)(d_n\times z)\right].
\]
The inner field equals $b(t-n)d_n$ and the whole path stays there. Curl enforces zero divergence and zero spatial mean. Bounds on $k$ spatial and $a$ time derivatives are $C_{k,a}|d_n|r_n^{-k}$. Pulses paste smoothly. Define $f=\partial_t U+\operatorname{div}(U\otimes U)-\nu\Delta U$. Derivative bounds and the product rule give the asserted decay. Every term has zero spatial mean.

## Limits

The forcing is chosen from the trajectory. It need not become exactly stationary. This lemma neither preserves a register of old symbols nor implements a machine, and it says nothing about uncontrolled Navier–Stokes dynamics. Taking $|d_n|=r_n^2$ with rapidly shrinking $r_n$ is insufficient for all derivative orders.

## Tried on

- Yang–Mills (2026-12-22) — **ARGUED, no direct use seen.** A prescribed smooth forcing can encode tiny changes, whereas there is no such control of the equilibrium weight.
- Forced Euler reachability (2026-12-22) — **CHECKED, worked for one assigned path.** The same construction with $\nu=0$ works. Requiring one autonomous forcing or robustness under fixed positive perturbations invalidates this argument.
