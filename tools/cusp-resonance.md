---
name: Diagonal synthesis of a cusp integrating factor
does: Solves the inverse integrating-factor problem by one weighted compatibility test, with convergence.
use_when: The singular divisor is quasihomogeneous and the adjustable term is dual to the Euler field.
kind: construction
field: Complex foliations
status: proved
checked: Codex recomputed the wedge identity, the resonant kernel and the convergence bound
source: https://arxiv.org/pdf/2612.36898v1 Proposition 4.9, Theorem B and Lemmas 6.1–6.2, pp. 20–21
found: 2026-12-28
---

## Statement

PROVED. Let \(f=y^2+x^3,\ \omega_b=df+b(3y\,dx-2x\,dy)\) at the complex origin, \(b\) holomorphic with \(b(0)=0\). Prescribe \(\alpha\in\mathbb C\) and a holomorphic unit \(\psi\). Write \(P_j\) for polynomials homogeneous of weight \(j\) with weights \(2,3\), allowing the zero space, and \(\psi_j\) for homogeneous components. Set \(H=2y\partial_x-3x^2\partial_y,\ N=6\alpha-5\). To solve \(d(\psi f^{-\alpha}\omega_b)=0\) on local branches off \(f=0\), put \(u=\psi b,\ u_0=0\). For \(j\ge2,\ j\ne N\) take \(u_j=H(\psi_{j-1})/(j-N)\). If \(N\) is an integer at least 2, require \(H(\psi_{N-1})=0\), then take \(u_N\) arbitrary in \(P_N\). These are all solutions and they converge.

## Why it works

CHECKED. With \(E=2x\partial_x+3y\partial_y\), the \(dx\wedge dy\) coefficient after removing \(f^{-\alpha}\) is \(H\psi-(E+5-6\alpha)u\). The first operator raises weight by one. Nonzero inverse denominators are bounded for fixed \(N\). The differentiated series converges absolutely on smaller polydiscs. For the compatibility test write a polynomial as \(A(x,f)+yB(x,f)\). Its \(H\)-derivative vanishes only if \(A_x=0\) and \(2(f-x^3)B_x-3x^2B=0\). The leading \(x\)-coefficient of degree \(d\) in nonzero \(B\) would be multiplied by \(-(2d+3)\), impossible. Hence the kernel is precisely \(\mathbb C[f]\).

## Limits

This prescribes the integrating factor, with the coefficient \(b\) unknown. It does not decide the forward problem for arbitrary \(b\). I did not check the complete holonomy classification or the cited orbit-density theorem.

## Tried on

- Yang–Mills (2026-12-28) · ARGUED. No use seen. A renormalization flow would first need a convergent diagonalization and control of all marginal modes. Neither follows from this two-variable calculation.
