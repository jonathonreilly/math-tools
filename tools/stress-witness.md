---
name: One signed stress test beyond an energy threshold
does: Force a uniform finite-time contraction by excluding nonlinear trapping in a dissipation kernel at every amplitude.
use_when: Energy only controls the complement of a critical space, and one observable sees a definite quadratic drift on that space.
kind: decay-and-gaps
field: Hydrodynamic stability
status: proved
checked: CHECKED by Codex by proving the finite-dimensional form including unbounded initial amplitudes
source: https://hexagonmath.org/2612.07008v1 §3, stress inequality and steps 1–3 of the contraction argument
found: 2026-12-26
---

## Statement

CHECKED finite-dimensional form of the PROVED argument. On a finite-dimensional real Euclidean space consider \(\dot x=Lx+B(x,x)\) with \(B\) bilinear, \(\langle B(x,x),x\rangle=0\), and \(S=-(L+L^*)/2\ge0\). Write \(K=\ker S\). Assume no complex eigenvector of \(L\) belongs to \(K_{\mathbf C}\). Suppose a real linear functional \(\ell\) vanishes on \(K\), \(\ell L|_K=0\), and \(\ell B(k,k)\le-c\|k\|^2\) there for some \(c>0\). Then a common \(q<1\) gives \(\|x(1)\|\le q\|x(0)\|\) for all initial states. This holds uniformly for sufficiently small perturbations of \(L\) with \(B\) fixed.

## Why it works

CHECKED. Otherwise normalize counterexamples with \(L_n\to L,\ r_n=\|x_n(0)\|>0,\ z_n=x_n/r_n\), endpoint norms at least \(1-o(1)\). The energy inequality bounds norms above by \(e^{\|L_n-L\|}\) and backwards from the endpoint by \(1-o(1)\) below. It forces \(\int_0^1\langle Sz_n,z_n\rangle\to0\). Write \(z_n=k_n+w_n\) by orthogonal projection onto \(K\). Then \(w_n\to0\) in time \(L^2\). Choose times in the first and last quarters with \(w_n=o(1)\). Integrating \(\ell\dot z_n\) between them yields
\(r_n(c/2-o(1))\le o(1)\), since all mixed quadratic terms inside the bracket are \(o(1)\). Thus \(r_n\to0\) even if initially unbounded. A subsequence converges uniformly to a unit linear orbit in \(K\). Its span is invariant by differentiation and must contain a complex eigenvector, a contradiction.

## Limits

PROVED in the source with PDE estimates. A modified shear profile gives the signed test against mean momentum. For infinite dimensions the complement needs coercivity and the critical coordinates need compactness. I did not check the all-period estimates or numerical thresholds. No explicit contraction factor follows here.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. The direct transfer-semigroup attempt fails. A self-adjoint linear generator has no quadratic stress and every genuine kernel vector is invariant. A different nonlinear evolution would need a proved comparison to physical time and uniform control of almost-critical modes.
