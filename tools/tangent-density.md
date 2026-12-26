---
name: Reciprocal tangential density quadrature
does: Assign surface weights to an irregular particle cloud using a symmetric tangent projection and an orientation filter.
use_when: Surface particles cluster, disappear or lie near an opposing sheet while their volume weights barely change.
kind: other
field: Meshfree numerical analysis
status: tested-only
checked: Reader checked symmetry, coincident duplication and the exact planar lattice sum
source: https://arxiv.org/pdf/2612.40875 §2.3 (19)–(20), §5 and Appendix A.2 (A.2)–(A.4), pp. 8, 23, 36–38
found: 2026-12-26
---

## Statement

ARGUED algorithm, tested numerically. Given detected surface particles at $x_i\in\mathbb R^D$, $D=2,3$, with coherent unit normals $n_i$ (the paper normalizes nonzero kernel-support deficiency vectors), choose $0<h_s\le h$, $d_*>0$ and $0<\theta_*<\pi$. For $i\ne j$ take $r=x_j-x_i$. Require $\|r\|<2h$, $n_i\cdot n_j>\cos\theta_*$ and $|r\cdot m|<d_*$ for $m=(n_i+n_j)/\|n_i+n_j\|$. On retained pairs put $t_{ij}=\sqrt{\|r\|^2-(r\cdot m)^2}$. For a nonnegative normalized radial surface kernel of radius $2h_s$ with positive central value, use
$$A_i=\left[W_{D-1}(0,h_s)+\sum_{j\ {\rm retained}}W_{D-1}(t_{ij},h_s)\right]^{-1},\qquad
\int f\,dS\ \approx\sum_i A_i f(x_i).$$
In two dimensions use $W_1=5(1-q/2)^3(1+3q/2)/(8h_s)$ for $0\le q=t/h_s<2$, zero otherwise. The reported settings use $h_s=h$, $d_*$ one initial spacing, $\theta_*=60^\circ$.

## Why it works

CHECKED. Both endpoints compute the same pair weight. Duplicating **every** sample $m$ times at identical positions with identical normals multiplies each denominator by $m$ including the self term, leaving quadrature unchanged. For a straight infinite row with spacing $a$ and $h_s=h=2a$, the noncentral polynomial factors at distances $a,2a,3a$ are $189/256,80/256,13/256$. The denominator is $1025/(1024a)$, giving $A_i=1024a/1025$.

CHECKED separately, §2.5 (29)–(31), p. 11. If the masses change at a common distributed rate with total liquid mass $M=\sum_i m_i>0$, the sensible energy change from mass alone at fixed temperatures is $c_p\sum_i\dot m_i T_i$ for constant $c_p$. To match interface removal at rate $\dot m_{\rm evap}$ and saturation temperature $T_s$, let $R=-\dot m_{\rm evap}c_pT_s-c_p\sum_i\dot m_i T_i$. The proposed volumetric source $q_i=\rho_i R/M$ indeed supplies $\sum_i(m_i/\rho_i)q_i=R$. This is a rate identity. Time-discrete updates can have additional cross terms.

## Limits

This is a local planar approximation. Nearby same-facing sheets within the normal slab can be double counted in the density. An isolated point receives $8h_s/5$ in two dimensions regardless of the size of its unsampled neighborhood. I did not reproduce the numerical benchmarks or see a uniform convergence theorem.

## Tried on

- Yang–Mills (2026-12-26), ARGUED. No direct use. Geometric reweighting does not preserve the gauge integral.
