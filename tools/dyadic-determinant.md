---
name: Dyadic oscillation from displaced zeros of a cyclic shift
does: Build bounded local operators with converging moments but oscillating normalized log pseudodeterminants.
use_when: Approximating a logarithm near zero is the only discontinuous step in a limit argument.
kind: counterexample
field: Spectral approximation and topology
status: proved
checked: CHECKED the block matching, diagonal products, both parity limits and the moment contrast by hand
source: https://hexagonmath.org/2612.05841v1 Thm 1.6, §3 steps 2–5 PDF pp. 16–19
found: 2026-12-22
---

## Statement

PROVED. Set $n=2^a$, $m$ an integer at least 2. In the finite upper unitriangular group of size $n^3$ over $\mathbb Z/n$, take $t=I+E_{12},x=I+E_{23},z=I-E_{13}$. Let $A_n$ be left multiplication by $(1-x^3z^{-1})(m-t)(1-x)$ on the group algebra with orthonormal group basis. The kernel has dimension $n^2$. Then $n^{-3}\log\det' A_n$ (product of **positive singular values**) tends to $(11/15)\log m$ along even $a$ and $(3/5)\log m$ along odd $a$. CHECKED every fixed normalized moment of $A_n^*A_n$ stabilizes because each fixed word eventually has the same identity test as over the integers.

## Why it works

Fourier transform on $\langle x,z\rangle$. For $n$th roots $\eta,\omega$ the block is $D_r(mI-T)D_p$, $T e_j=e_{j+1}$ cyclically, $p_j=1-\eta\omega^j$, $r_j=1-\eta^3\omega^{3j-1}$. Write $d=\operatorname{ord}\omega$. Unless $\eta\in\mu_d$ the middle determinant is $m^n-1$. Otherwise shift indices to remove $\eta$. Delete columns $0$ and rows $J_d=3^{-1}$ modulo $d$ in each period, taking $1\le J_d\le d$. Only one matching remains. It uses $J_d-1$ diagonal edges per period. Deleted dimensions sum to $\sum_{d\mid n}d\varphi(d)n/d=n^2$.

The diagonal factors add $2\log n/n$ by the root-of-unity product. Intact blocks have fraction tending to $1/3$. Broken blocks contribute $\log m\sum_{d\mid n}\varphi(d)(J_d-1)/n^2$. For $d=2^h>1$, $3J_d=1+c_hd$ with $c_h=2,1$ for even, odd $h$. Thus the limiting coefficient is $(c_a+c_{a-1}/4)/(6(1-1/16))$, adding $2/5$ or $4/15$.

## Limits

The conclusion concerns a singular-value product. The later topological realization uses thickening, dual complexes and control of regulators. I did not verify that passage. There is no assertion about Wilson transfer operators.

## Tried on

- Yang–Mills (2026-12-22). ARGUED. Worked as a warning against deducing a logarithmic spectral integral from fixed moments. Test any proposed determinant reduction for uniform integrability at zero. The original partition function is a trace before taking the logarithm, so this example alone cannot reject it. Related target is torsion approximation for closed aspherical manifolds.
