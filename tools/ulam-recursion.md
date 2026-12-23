---
name: Coarse-grid contraction for BV noise
does: Certify continuous mixing and fine-grid stationary error from a single coarse discretization.
use_when: A transfer step ends with additive smoothing whose directional variations are known.
kind: computation-to-proof
field: Random dynamical systems
status: proved
checked: none
source: [arXiv 2612.06793](https://arxiv.org/abs/2612.06793) Thms C–D, §§4–5, [2026-12-07 L27–35](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-07-luna.md#L27-L35)
found: 2026-12-07
---

## Statement

On the unit $d$-torus let $L=NP$ where $P$ transfers a nonsingular measurable map and $N$ convolves a BV probability density $\rho$. For uniform cube averaging $\pi_h$ set $L_h=\pi_h N\pi_h P\pi_h$, $\theta_h=h\sum_i\mathrm{var}_i(\rho)/2$. On mean-zero $L^1$ take $C_0=1,C_i\ge\|L_H^i\|$. Set $F_0=F_1=1$ and $F_{n+1}=C_n+\theta_H[F_n+\sum_{i=0}^{n-1}C_i(F_{n-1-i}+F_{n-i})]$ for $n\ge1$. If $F_k<1$, $L$ mixes to a unique density $f$ and every stationary density $f_h$ of $L_h$, $h=H2^{-m}$, $m\ge0$, satisfies $\|f-f_h\|_1\le3\theta_h\sum_{j<k}F_j/(1-F_k)$.

## Why it works

Bound both $N(I-\pi)$ and $(I-\pi)N$ by translation variation. Telescope powers before summing contraction blocks.

## Limits

The sum over dimensions and shrinking noise can erase the margin. Rounded grid norms need outward bounds.

## Tried on

- Yang–Mills mass gap (2026-12-07): Open. Test both smoothing estimates uniformly on compact links. The scan found interval examples only, without a kernel-checked gauge certificate.
