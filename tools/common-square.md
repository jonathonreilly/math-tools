---
name: A common quadratic correction for coupled maximum principles
does: Absorb gradient errors in a cooperative barrier comparison while preserving which component is extremal.
use_when: A componentwise quotient has the right drift sign but an uncontrolled positive gradient square at first contact.
kind: comparison
field: Geometric evolution equations
status: conditional
checked: CHECKED here as a conditional smooth maximum principle only, no replay of the announced flow proof
source: https://arxiv.org/pdf/2612.36462 §5, pp. 9–11, estimates (6)–(7) and the six tests
found: 2026-12-27
---

## Statement

ARGUED use in a Ricci flow announcement. CHECKED sufficient analytic form. On a compact smooth parabolic cylinder let $H$ be a smooth real vector, $\Psi_i>0$ smooth, $z_i=H_i/\Psi_i$. Write $P_i=\partial_t-D_i$ with $D_i$ spatial diffusion plus drift, nonnegative second-order matrix and no zeroth-order term. At each point and for each signed maximum $u=\sigma z_i=\max_j |z_j|$, $\sigma=\pm1$, suppose
$$P_i(\sigma z_i)\le-\delta u+A|\nabla H|^2+F,\qquad
P_i|H|^2\le-b|\nabla H|^2+B|H|^2+G,$$
where $\delta,b>0$, $A,B,F,G\ge0$ constants. Choose $\kappa>0$ with $\kappa b\ge A$ and assume $\kappa(B+\delta/2)|H|^2\le\delta u/2$ throughout. For $V=\max_i|z_i|+\kappa|H|^2$,
$$\sup V\le\max\{\sup_{\rm parabolic\ boundary}V,\ 2(F+\kappa G)/\delta\}.$$

## Why it works

CHECKED. Use every signed quotient plus the **same** square. An active smooth test is still an extremal quotient, so positive couplings times signed neighbor differences are nonpositive. At a global maximum of the envelope the active test also has a maximum. The two displayed inequalities give $0\le P_i(\sigma z_i+\kappa|H|^2)\le-\delta V/2+F+\kappa G$ away from the parabolic boundary.

ARGUED application. In the cap the original Ricci tensor vanishes on tangent directions to the zero section. The paper changes the three diagonal coordinates and strictifies the barrier by a radial factor. If $M\le C_0(1+S)H_S+C_S e$ and $H_S\le(r_0/S)^p(M+e)$ with $p>1$, choose $S$ to make $C_0(1+S)(r_0/S)^p<1/2$ before sending $e$ to zero.

## Limits

The inequalities, the positive change of coordinates and the limiting sign of the singular radial drift at a tip require proof in each geometry. Those assertions and the ancillary Lean archive were not verified. The result above assumes an ordinary smooth cylinder.

## Tried on

- Yang–Mills (2026-12-27) — ARGUED, untested. Check whether linearized block evolution can preserve a common cone after removing gauge modes. A negative off-diagonal coefficient in the proposed coordinates defeats this comparison unless separately dominated.
