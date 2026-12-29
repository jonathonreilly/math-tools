---
name: Absorbing a differentiated forcing in both divergence and projected equations
does: Trades a spatial derivative on an external field for its time derivative while preserving the constraint and the magnetic energy.
use_when: A transport derivative of a rough field enters a second-order equation and Helmholtz projection alone would leave a derivative in the scalar equation.
kind: comparison
field: Free-boundary ideal magnetohydrodynamics
status: proved
checked: Codex checked both cancellations in density variables, the recovery formula and why the lifting has controlled boundary trace.
source: https://hexagonmath.org/pdf/2612.07555v1 Lemma 5.1, (5.8)–(5.9), Lemma 12.1(ii) pp. 24–31 and (12.40)–(12.41) p. 45
found: 2026-12-28
---

## Statement

PROVED. Here is the algebraic part of the shifted estimate. Use smooth fields on the unit ball in \(n\ge2\), a smooth positive metric density \(\kappa\) and a smooth, stationary, Euclidean divergence-free field \(B\) tangent to the sphere. Write \(Bf=B\cdot\nabla f\), \(LZ=[B,Z]\), \(D=\kappa^{-1}\partial_t\kappa\), \(M=\kappa^{-1}L\kappa\) (conjugated operators). Suppose
\[
 (D^2-M^2)W+A W-\sum_{j=0}^2 Q_j W_j=MH+F_0,\qquad
 (W_0,W_1,W_2)=(W,DW,MW),
\]
where \(\operatorname{div}(\kappa A Z)=0\) and
\(\operatorname{div}(\kappa Q_j Z)=m_j\operatorname{div}(\kappa Z)\)
for smooth scalars \(m_j\). Let \(S f=\nabla q+\bar f\,y/n\) with \(\bar f\) the spatial mean, \(\Delta q=f-\bar f,\ \partial_Nq=0,\ \bar q=0\). Define
\[
 f=\operatorname{div}(\kappa W),\quad \psi=\operatorname{div}(\kappa H),\quad
 g=f_t,\quad h=Bf+\psi,\quad
 R=m_0 f+m_1 g+m_2(h-\psi)+\operatorname{div}(\kappa F_0).
\]
Then \(f_t=g,\ g_t=Bh+R,\ h_t=Bg+\psi_t\). Put \(Z=\kappa^{-1}Sf,\ W_*=W-Z,\ H_*=H-\kappa^{-1}S\psi,\ U_*=DW_*,\ V_*=MW_*+H_*\). These starred fields are divergence free after multiplication by \(\kappa\), and
\[
 DV_*=MU_*+DH_*,\qquad
 MW+H=V_*+\kappa^{-1}(Sh+K_1 f)
\]
with \(K_1=LS-SB,\ K_2=LK_1-K_1B\). The equation for \(U_*\) becomes
\[
 \kappa(DU_*-MV_*)=
 \kappa(F_0-AW+\textstyle\sum Q_j W_j)
 -SR+K_1\psi+2K_1(h-\psi)+K_2 f .
\]
There is no \(B\psi\) or \(MH\) left on the right. For fixed smooth \(B\) and integer \(s\ge1\), \(S,K_1,K_2:H^{s-1}\to H^s\) are bounded.

## Why it works

CHECKED. Flat divergence intertwines \(L\) with \(B\), and time commutes with \(L\). Expanding twice gives \(L^2S=SB^2+2K_1B+K_2\). In the lifted scalar equation the apparently expensive term is \(SB\psi=LS\psi-K_1\psi\). The \(LS\psi\) cancels exactly against the part of \(MH\) removed from the magnetic shift. Shifting just the projected equation misses that cancellation.

PROVED. To retain a derivative of gain in the commutators, conjugate \(S\) by the flow of \(B\) on vectors and by the inverse flow on scalars. The domain and volume stay fixed. Differentiate the pulled-back Neumann variational form once and twice. Only metric coefficients change in that form, so the new potentials are controlled by Neumann estimates on divergence-form sources. The lift has normal trace \(\bar f/n\). For the MHD normal operator, the negative gradient of the harmonic extension of \(dp(W)\) from a zero-pressure boundary, \(AZ=\bar f A(\kappa^{-1}y/n)\).

## Limits

The identities use only the displayed divergence specifications. The tame estimates in the paper additionally use the specific projected lower-order blocks, metric, admissible embedding and positive Taylor sign. For \(H=\dot B\) a time-independent solenoidal variation one has \(\psi=\dot B\cdot\nabla\kappa\) and \(\kappa DH=\kappa_t\dot B\). At order \(s\) this costs \(H^s\) on the variation. A general time-dependent source must also pay for \(DH,\psi_t\). I checked the shift, not every high-order estimate or the nonlinear uniqueness proof.

## Tried on

- **Yang–Mills, 2026-12-28. CHECKED · direct lifting fails.** The defect from interchanging covariant derivatives is \([F_{ij},Z]\). Even after excluding exact stabilizers, a flat SU(2) background can make the lift arbitrarily large. With alternating links and bounded plaquette curvature the lift of the bracket itself can cost order \(1/a\) on a unit input at spacing \(a\). [A unitary factorization](plaquette-commutator.md) gives a bound for a precise skew loop if the source has one controlled derivative. **ARGUED · open.** Test whether a constrained response produces exactly this combination before projecting it. There is no Wilson rate estimate.
- **Ideal MHD regularity. ARGUED · untested beyond the paper.** For stability near a putative singular flow, first check whether the two pulled-back Neumann coefficient derivatives stay bounded. The shift by itself gives no global regularity theorem.
