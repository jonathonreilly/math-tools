---
name: Harmonic selection from joint exponential moments
does: Obtain an analytic real pressure profile by selecting individual zero-free realizations.
use_when: Sample traces never vanish but averaging them may introduce zeros.
kind: rigidity
field: Complex analysis and equilibrium statistical mechanics
status: proved
checked: CHECKED here by comparing probability exponents and controlling the loss for each point
source: [Family 271, §7, selection from moment bounds and equilibrium radius](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-spherical-magnetization-law-for-the-three-dimensional-quantum-Heisenberg-ferromagnet-October-5-2026/spherical-magnetization.pdf)
found: 2026-12-22
---

## Statement

PROVED. On $\Re z>0$ let $F_n$ be random holomorphic functions almost surely nowhere zero, $T_n>0$ tending to infinity, and $s:(0,\infty)\to\mathbb R$ locally Lipschitz. Assume locally uniformly
$\limsup(T_n^{-1}\log E|F_n(z)|^2-2s(\Re z))\le0$.
Enumerate a countable dense set $x_i>0$ starting at 1. For every fixed $q$ let $U_n=\prod_{i\le q}|F_n(x_i)|^2$. Require
\[
 T_n^{-1}\log E U_n^k\longrightarrow 2k\sum_{i\le q}s(x_i),\qquad k=1,2.
\]
Then $s$ has a harmonic extension $v$ to the half-plane satisfying $v(z)\le s(\Re z)$. In particular $s$ is real analytic.

## Why it works

CHECKED. Write $u_n=T_n^{-1}\log|F_n|$. Paley–Zygmund makes $U_n\ge EU_n/2$ cost only $\exp(-o(T_n))$. On a fixed compact, cover by disks with oscillation of $s$ below $\delta/4$ on their doubles. Submean for $|F_n|^2$ then Markov bounds the probability of any $u_n>s+\delta$ by $C\exp(-\delta T_n)$ eventually. Select a simultaneous realization. The sum lower bound costs at most $(q-1)\delta+o(1)$ at each point. Exhaust the domain with $\delta=q^{-2}$. Harnack for an upper constant minus $u_n$, anchored at 1, gives compactness. Continuity fills the dense set.

## Limits

Individual second moments do not supply joint product rates. The logarithm of an averaged trace need never enter. The paper builds auxiliary random products for negative quadratic perturbations and eliminates cross terms between replicas. I did not verify that construction in full.

## Tried on

- Yang–Mills mass gap (2026-12-22) — ARGUED, untested. For competing vacuum branches use a negative square of a block observable to separate slopes. Check two replicas first. A nonzero extensive cross term spoils the rate identities. Even success would address phase selection and would leave the excitation gap open.
