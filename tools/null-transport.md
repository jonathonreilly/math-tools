---
name: Null transport extraction of a dilaton
does: Convert a first-order radial kernel on a two-dimensional throat into two components of an overdetermined Hessian equation.
use_when: An adjoint coupled system factors in null directions but only one component can be decoupled.
kind: algebraic
field: Mathematical relativity
status: proved
checked: CHECKED by Codex by differentiating the two vector fields and reconstructing the missing tensor component.
source: https://arxiv.org/abs/2612.39788 §3.5 equations 3.48–3.62 and Appendix C.3
found: 2026-12-26
---

## Statement

PROVED locally. On \(r>0\) with metric \(g=-r^2dt^2+dr^2/r^2\), write \(L=r^{-2}\partial_t+\partial_r,\ N=(\partial_t-r^2\partial_r)/2\). For smooth \(u\) with \((N+r)u=0\), set \(\chi=-Lu\). Then \(N\chi=u,\ \Box\chi=2\chi,\ \nabla^2\chi(N,N)=0\). The equation \(\nabla^2\chi-g\Box\chi+g\chi=0\) holds iff \(L^2\chi=0\).

## Why it works

CHECKED. On scalars \(NL=L(N+r)-1\) and \(-2LN=\Box\). The connection gives \(\nabla_NN=-rN,\ \nabla_LL=0\). Thus \(N\chi=u\) and the \(NN\) Hessian is \((N+r)u\). Trace and two null values determine a symmetric two-tensor. In the separated adjoint system choose the electromagnetic radial factor \(u=LR_2\) in this kernel to cancel its feedback into the gravitational equation. The angular inhomogeneous equation still needs a solution.

## Limits

Imposing the other null equation is essential. For example \(u=r^2 F(t-1/r)\) solves the transport equation for arbitrary smooth \(F\), whereas \(L^2\chi=-L^3u\) need not vanish. No global angular admissibility or coupled Hertz reconstruction was verified.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED · No direct use. The throat wave mass is a local equation coefficient, with no spectral implication for flat four-dimensional gauge theory.
