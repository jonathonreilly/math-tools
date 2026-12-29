---
name: End replacement by angular heat flow and a trace-free correction
does: Turn a timelike hyperboloidal end into a flat end at vanishing mass cost while protecting every enclosing area.
use_when: A gluing must preserve a saturated energy cone and an infimum over cuts that may escape to infinity.
kind: construction
field: Geometric analysis of the Einstein constraints
status: proved
checked: Codex checked the obstructed harmonic, cancellation coefficients, cone exponents and area factor by hand.
source: OpenAI math [260.13 §§1–6, especially round-leaf collar and outer bending](https://github.com/openai/math/blob/25d68c071b/preprints/Area-controlled-end-replacement-and-the-Bondi-Penrose-inequality-in-the-CKS-class-September-27-2026/paper.pdf)
found: 2026-12-28
---

## Statement

**PROVED** On a smooth connected orientable three-manifold complete with compact smooth nonempty boundary and exactly one end, let $g,K$ be a smooth metric and symmetric tensor. Assume
\[
 C=(R_g+(\operatorname{tr} K)^2-|K|^2)/2\ \ge\
 |\operatorname{div}(K-(\operatorname{tr} K)g)|_g .
\]
Write $h=dr^2/(1+r^2)+r^2\sigma$ for the round hyperbolic background, $\sigma$ unit spherical, $a=g-h,\ b=K-h$. Require the following component expansions in order $rr,rA,AB$,
\[
 a=(r^{-5}m^r+O_3(r^{-6}),O_3(r^{-3}),r^{-1}m^g+O_3(r^{-2})),\quad
 b=(O_2(r^{-5}),O_2(r^{-3}),r^{-1}m^K+O_2(r^{-2})).
\]
Leading coefficients are smooth on the sphere. Subscripts count angular and $r\partial_r$ derivatives. Put $f_*=(\operatorname{tr}_\sigma(m^g+2m^K)+2m^r)/4$, $(E,P)=\operatorname{avg}[(1,\omega)f_*]$, and assume $E>|P|$. In a Lorentz-balanced chart, for every sufficiently large $R$ there are smooth $(G,k)$ satisfying the same cone inequality and unchanged inside $R$, with
\[
 G\ge(1-C_0R^{-3})g,\quad G-\delta=O_j(r^{-1})\text{ for every fixed }j,\quad
 k=0\text{ far out},\quad 0\le E_{\rm ADM}-\sqrt{E^2-|P|^2}\le 2R^{-1/2}.
\]
The new data are complete, with integrable constraints and zero ADM momentum. Every smooth surface area, hence its infimum over the same enclosing cuts, retains at least the displayed metric factor.

## Why it works

**PROVED** Recompute $f_*$ in the rest chart. Insert a radial mass increment $c'_R=wr^{-3/2}$ and a normal tensor increment $w/r^2$ before rounding the leaves, with $w$ rising smoothly from 0 to 1 on $[R,2R]$. Write the momentum covector as radial $Q$ and angular $Z$, transporting the old angular norm isometrically. The two margins $\delta(C-Q),\delta(C+Q)$ are at least $wr^{-7/2},wr^{-2}$. Their product pays $|\delta Z|^2\le C_1^2 w^2r^{-6}$ even at a flat cutoff start.

On round leaves use $G=u^{-2}dr^2+r^2\sigma$, $A=1+v^2$, $u^2=A-2F/r$. Turn on heat while $v=r$, remove the extra normal component, then bend $v$ to zero by $2R^2$. In the bending region take
\[
 F=e^{t\Delta_\sigma} f_*+c_R,\quad t'=1/(2rA),\quad
 k_{NN}=v',\ k_{NT}=0,\quad
 k_T=vr\sigma+\frac{r(v'-v/r)}{A}(\nabla^2_\sigma\psi)^\circ .
\]
For each harmonic degree $\ell\ge2$ take $\psi_\ell=F_\ell/(1-\ell(\ell+1)/2)$ and no other modes.

**CHECKED** Divergence of this trace-free Hessian is $d(1+\Delta_\sigma/2)\psi=dF$ exactly because balancing removes degree one. Integration against $d\omega_i$ shows why that mode is impossible. The tensor cancels $(v'-v/r)dF/(rA)$ in momentum. Heat gives $2F_r/r^2=\Delta_\sigma F/(r^3A)+2r^{-7/2}$, cancelling the leading lapse term. Residuals of order $r^{-4}$ fit. In the collar $r^{-11/2}\ge C_1^2r^{-6}$ once $r\ge C_1^4$. The area factor is the square root of the product of two relative eigenvalues.

## Limits

**CITED** The numerical asymptotically flat Penrose inequality is a separate input for the Bondi application. No development at null infinity is constructed. I did not rederive the chart covariance or every collar remainder. Constants depend on the original end.

## Tried on

- **ARGUED** Yang–Mills (2026-12-28) — Only the unequal cone margins look transferable. Split a positive boundary operator into a dominant line and its complement. Test the off-diagonal cost on one physical block by a Schur complement before taking absolute values. Kill this use if the complement has a zero mode reached by the coupling, or the summed cost grows with the number of boundary links. Untested.
- **ARGUED** Bondi–Penrose inequality for less regular null ends (2026-12-28) — Check whether the weighted collar errors still carry the common factor $w$ with fewer angular derivatives. Open.
