---
name: A phase-uniform lattice Lieb–Thirring estimate at low potential
does: Recover a nearly classical trace constant for a sum of separately softened directional Laplacians.
use_when: Gauge phases obstruct a global Fourier transform and the potential is small compared with the kinetic cutoff.
kind: bound
field: Spectral theory
status: proved
checked: CHECKED by Codex by contraction comparison, interpolation error and dimension recursion
source: https://hexagonmath.org/2612.07051v1 §6, arbitrary-phase trace theorem
found: 2026-12-26
---

## Statement

PROVED. On \(\ell^2(\mathbb Z^d)\), \(d\ge1\), let \(D_i g(x)=g(x+e_i)-\pi_{x,i}g(x)\) for arbitrary unit complex phases. Set \(T_i=D_i^*D_i,\ \varphi(t)=\Lambda t/(\Lambda+t)\) with \(\Lambda>0\). For \(0<\delta<1/8\) and bounded real \(V\) with finitely supported positive part and \(V\le c_d\delta^2\min(1,\Lambda)\),
\[
 \operatorname{Tr}\big(\sum_i\varphi(T_i)-V\big)_-^{3/2}
 \le(1+C_d\delta)\frac{\Gamma(5/2)}{(4\pi)^{d/2}\Gamma((5+d)/2)}
       \sum_x V_+(x)^{(3+d)/2}.
\]
Here \(c_d>0\) is sufficiently small and \(C_d<\infty\).

## Why it works

CHECKED. In one dimension with Hilbert-valued functions and \(0\le Q(n)\le qI\), set \(j=(1+D^*D/\Lambda)^{-1/2}\). Since \((1-j)^2\le\varphi(D^*D)/\Lambda\), replacing \(g\) by \(jg\) in the potential costs a \(1+\delta\) factor and \(2q/(\delta\Lambda)\) times the kinetic term. The comparison is a congruence by a contraction, which cannot enlarge negative eigenvalue magnitudes by min–max. Linear interpolation to the continuum is another contraction preserving gradient energy. A nearest-site constant potential costs \(O(q/\delta)\) times that energy by the same weighted square estimate. CITED Laptev–Weidl gives the operator-valued constant \(3/16\).

Remove phases in one direction at a time. The negative part of the transverse operator is an operator-valued potential bounded by \(qI\). After applying the line estimate the transverse moment is 2. Use \(u_+^2=\frac8{3\pi}\int_0^\infty t^{-1/2}(u-t)_+^{3/2}dt\) and induct with \(V-t\). The beta integral gives \(L_{3/2,1}L_{2,d-1}=L_{3/2,d}\) for \(L_{\alpha,d}=\Gamma(\alpha+1)/[(4\pi)^{d/2}\Gamma(\alpha+1+d/2)]\).

## Limits

ARGUED. Separate directional softening is built in. The trace moment discounts states very near zero. No explicit dimension constants or verification of the many-body inputs here.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No direct gap use. This bound ignores all phases, including abelian ones. A bound on small negative moments does not exclude positive spectrum arbitrarily near zero.
