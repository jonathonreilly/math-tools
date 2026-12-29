---
name: Recovering normal derivatives on a receding interior domain
does: Combines global conormal bounds with an interior curl estimate whose moving boundary absorbs both characteristic fluxes uniformly in a cutoff.
use_when: A regularized force is a gradient only off a thin boundary layer and a transport is tangent only on the true boundary.
kind: bound
field: Free-boundary ideal magnetohydrodynamics
status: proved
checked: Codex corrected a speed sign on p. 8 by hand, checked normal recovery and verified the flux polynomial in Lean.
source: https://hexagonmath.org/pdf/2612.07555v1 §§2–4, Lemmas 2.1–3.1 and Theorem 3.2, pp. 4–9
found: 2026-12-28
---

## Statement

PROVED with a sign correction in the proof. On the unit ball \(\Omega\subset\mathbb R^n,\ n\ge2\), work on \([0,T]\) with a smooth uniformly positive metric \(g\), density \(\kappa=\sqrt{\det g}\) and smooth \(p\) vanishing on the boundary with strictly negative outward metric normal derivative. Take a smooth positive interior defining function \(\rho\) equal to \(1-|y|\) in a collar and constant near the center. Let \(\beta=p/\rho\). Let \(P_g\) subtract the gradient of the zero-Dirichlet solution of \(\Delta_g q=\operatorname{div}_g Z\) from a field \(Z\). Put
\[
 A_\epsilon W=-P_g[\chi(\rho/\epsilon)\nabla_g(\beta\,d\rho(W))],
 \quad D=\partial_t+\partial_t\log\kappa,\quad
 T_X=\mathcal L_X+\operatorname{div}_g X,\quad M=T_B .
\]
Here the scalar terms act by multiplication. Use smooth nondecreasing \(\chi\), zero up to \(1/4\), one from \(3/4\). Take \(B\) smooth, time independent and tangent on the boundary, and \(C_i\) smooth time-dependent endomorphisms. Suppose \(W,U,V,F\) are smooth metric-divergence-free fields solving
\[
 DW=U,\quad DU=MV-A_\epsilon W+P_g(C_0 W+C_1 U+C_2 V)+F,\quad
 DV=MU,\quad V(0)=MW(0).
\]
For every integer \(s\ge1\), choose \(c>L\) with \(|B\rho|\le L\rho\) near the boundary and \(\epsilon\) small enough that \(\epsilon e^{cT}\) remains in the collar of positive \(\beta\). On \(D_\epsilon(t)=\{\rho>\epsilon e^{ct}\}\),
\[
 \sup_{0\le t\le T}\big(\sqrt{E_s(t)}+\|(W,U,V)(t)\|_{H^s(D_\epsilon(t))}\big)
 \le C_s\big(\|W(0)\|_{H^{s+1}}+\|U(0)\|_{H^s}+\int_0^T\|F\|_{H^s}\,dt\big).
\]
The interior norm integrates Cartesian derivatives. Sum \(E_s\) over words of length at most \(s\) in \(T_X\) for rotations, a cut-off \(\rho\partial_\rho\) and interior coordinate fields spanning away from the collar. Each word contributes the global squared metric \(L^2\) norm of the differentiated triple and
\(\int\epsilon^{-1}\chi'(\rho/\epsilon)\beta\,|d\rho(T^I W)|^2\kappa\,dy\).
Constants depend on the smooth data, ellipticity, frame and time horizon, uniformly in \(\epsilon\).

## Why it works

PROVED. The density derivative preserves the divergence constraint. Pairing the projected force against a divergence-free vector and integrating by parts gives the positive collar form above. Commuting tangential fields through the cutoff costs only bounded profiles. Track covectors \(b\,d\rho+\rho\,\alpha\), closed under the tangential Lie derivatives. Divergence recovers the unweighted normal derivative of the normal component, and every remaining normal derivative is paired with \(\rho\). The Dirichlet projection commutator loses one fewer derivative than the differentiated projection by differentiating its weak equation.

CHECKED correction to the line before (3.7). For \(f=\rho-\epsilon e^{ct}\), the interior is \(f>0\), so \(N=-\nabla f/|\nabla f|\). Differentiating \(f(t,y(t))=0\) gives **\(v_n=f_t/|\nabla f|=-c\rho/|\nabla\rho|\)**. The printed intermediate minus before the partial derivative is wrong. The paper uses the correct negative value thereafter. In particular \(v_n+|B\cdot N|\le0\).

In this interior the lowered regularized force is exact. Curl kills it and the gradient corrections. For commuted curls \(u,v\) of \(U,V\) and \(b=B\cdot N\), the boundary integrand is
\[
 \tfrac14(v_n+b)|u+v|^2+\tfrac14(v_n-b)|u-v|^2
\]
plus a nonpositive term for \(W\). CHECKED the scalar polynomial componentwise in `work/Flux.lean`. For \(w=Z^\flat\), \(\partial_\rho w_i=(dw)_{\rho i}+\partial_i w_\rho\). Substitute into divergence and divide by \(g^{\rho\rho}>0\) to solve for \(\partial_\rho w_\rho\). Induction on the number of normal derivatives is pointwise, so no shrinking-domain extension constant enters. Gronwall closes the two energies.

## Limits

The global conormal estimate is indispensable. Interior exactness alone gives no control of the lost layer. A fixed nonzero normal transport speed at the true boundary defeats \(|B\rho|\le L\rho\). The speed test in the Lean file is an integer sign check only. I did not formalize the PDE, replay the full existence proof or independently check every commutator estimate.

## Tried on

- **Yang–Mills, 2026-12-28. ARGUED · direct transfer fails.** A spatially receding window would require a local hyperbolic flux inequality. The Wilson transfer step is an integral operator and the box is periodic. Even the covariant analogue of killing a gradient leaves a curvature commutator. No bound on the pressure defect follows.
- **Free-boundary Euler or ideal MHD singularity questions. ARGUED · untested.** Try to exclude concentration on a regular interior subdomain first. Loss of the Taylor sign or of an integrable tangency constant ends this estimate before it can decide breakdown.
