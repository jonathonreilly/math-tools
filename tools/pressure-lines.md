---
name: Total-pressure compensation along material lines
does: Bound finite-amplitude energy release by independent one-dimensional curve problems with free volume change.
use_when: Only a Jacobian and one directional derivative enter the energy of a deformation.
kind: bound
field: Ideal magnetohydrodynamics
status: proved
checked: CHECKED by Codex by flux disintegration and triangular Jacobians
source: https://hexagonmath.org/2612.07005v1 §2, Theorem A and Appendix A step 3
found: 2026-12-26
---

## Statement

PROVED. On a bounded smooth domain \(D\) with possible periodic directions, let smooth \(B\ne0,\rho>0,s,\Phi\) describe a static equilibrium. Assume \(\mathrm{div} B=0\), \(e(v,s)\) is \(C^2\) and convex in specific volume \(v>0\), \(p=-e_v(1/\rho,s)>0\), \(P=p+|B|^2/2\) and \(\nabla P=(B\cdot\nabla)B-\rho\nabla\Phi\). Lines close or meet walls at both ends, modulo null sets. Take smooth orientation-preserving diffeomorphisms \(X:D\to D\) isotopic to identity through maps respecting the walls, fixed on line-tied walls and mapping tangent walls to themselves. Put
\[
f(a,x,b,j)=\rho(a)[e(j/\rho(a),s(a))+\Phi(x)]+|b|^2/(2j),\quad
W[X]=\int_D f(a,X,D X\,B,\det DX)\,da.
\]
For each oriented line \(C\), minimize over piecewise smooth curves \(x\) in its homotopy class with the same fixed ends, and independently over positive piecewise smooth \(j\) bounded above and away from zero. Set
\[
I_C=\inf\int_C [f(a,x,|B|x',j)-f(a,a,B,1)+P(x)j-P(a)]\,d\ell/|B|
\]
with derivative in original arc length. Then \(W[1_D]-W[X]\le\int^*(-I_C)\,d\Psi\), where \(1_D\) denotes identity. Use entering flux \(|B\cdot n|dS\) on open lines, and push forward \(da/(\oint_C d\ell/|B|)\) on closed lines.

## Why it works

CHECKED. The pressure terms integrate to zero by change of variables. Flow time disintegrates volume as \(d\ell/|B|\) times conserved transverse flux. Dropping compatibility between lines can only lower the infimum. At an interior optimum in \(j\) the sum of gas pressure and magnetic pressure equals \(P(x)\).

## Limits

PROVED under extra geometry in §3. In straight layers the converse uses a thin ribbon with sheet label constant along a field line. For planar sheet map \(\phi_s\) and initial half-width \(h(u)\), prescribe transverse height derivative at fixed image \(v\) by \((h j_s/\det D\phi_s)(\phi_s^{-1}v)\). The two triangular changes of coordinates then give Jacobian \(j_s\). I did not check the global extension or its error estimates. General curved fields need not allow this converse.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No direct use. Independent link minimization after a change of variables loses the entropy and compatibility costs of closed Wilson surfaces.
