---
name: Gradient regularity by freezing only the axis
does: Bound the gradient Hölder norm and local Hessian energy of a scalar equation with a measurable eigenvalue along the gradient.
use_when: The second equation has a squared Hessian source and differentiating the first equation would cost a derivative of an uncontrolled coefficient.
kind: bound
field: Quasilinear elliptic equations
status: proved
checked: Codex verified the flux cancellation, scaling and borderline four-dimensional interpolation by hand.
source: OpenAI math [260.02 §5, special scalar estimate](https://github.com/openai/math/blob/25d68c071b/preprints/A-Charged-Reduction-of-the-Spacetime-Penrose-Inequality-in-Spatial-Dimensions-at-Least-Four-October-5-2026/paper.pdf) and [260.04 §7, local gradient estimate](https://github.com/openai/math/blob/25d68c071b/preprints/The-Kerr-Newman-Penrose-Inequality-for-Axisymmetric-Electrovacuum-Exteriors-October-5-2026/paper.pdf) and [260.12 §12, four-dimensional scalar regularity lemma](https://github.com/openai/math/blob/25d68c071b/preprints/Boundary-graph-deformations-for-the-spacetime-Penrose-inequality-September-27-2026/paper.pdf)
found: 2026-12-28
---

## Statement

**PROVED** Combine the three-dimensional and $n\ge4$ versions. On $B_2\subset\mathbb R^n$ or its upper half with smooth, uniformly elliptic metric of bounded smooth coordinate geometry, take a smooth real $z$ up to the flat face, constant on that face if present. Use boundary normal coordinates there. Set $P=\nabla_g z,\ H=\nabla^2_gz,\ e=P/|P|$ with any measurable unit choice at zeros for which the equation holds. Suppose a.e.
\[
 A:H=G,\qquad A=g^{-1}-(1-\chi)e\otimes e,\qquad
 0<c\le\chi(x)\le1,\qquad |P|\le M,\quad |G|\le Q.
\]
Only measurability of $\chi,G$ is needed. On the corresponding unit patch,
\[
 \|Dz\|_{C^\alpha}\le C(M+Q),\qquad
 \int_{B_r(x)\cap B_2^{(*)}}|H|^2dV_g
 \le C(M+Q)^2 r^{n-2+2\alpha}\quad(0<r<r_0)
\]
where $B_2^{(*)}$ denotes the given domain, $x$ lies in the smaller patch including the face, and $\alpha\in(0,1),C,r_0>0$ depend only on $c,n$ and geometry. Normalize by $M+Q$ when nonzero.

## Why it works

**CHECKED** Since $P\parallel e$ where nonzero,
\[
 A\,d(|P|^2/2)-GP=(H^\sharp-\Delta_g z\,I)P .
\]
Divergence on the right gives $|H|^2-(\Delta z)^2+\operatorname{Ric}(P,P)$. The first difference dominates $c'|H|^2-C'Q^2$ by $\Delta z=G+(1-\chi)H(e,e)$. This avoids differentiating $\chi$.

**PROVED** After odd reflection and rescaling, weak Harnack on $1-|P|^2$ for the normalized gradient gives a drop or closeness to a nonzero affine slope. In the latter case write $z=L+bY$. The Frobenius defect $1-\chi<1$ gives a Hessian estimate slightly above $L^2$ by absorption. Freeze $e$ at $DL/|DL|=a$ while keeping $\chi(x)$. The coefficient error goes to zero in every finite $L^q$, so the residual tends to zero in $L^2$. Remove it by a Dirichlet correction with contraction factor $1-c$. For the homogeneous remainder $Y_0$, $v=\partial_aY_0$ solves
$\Delta_{a^\perp}v+\partial_a(\chi\partial_a v)=0$ weakly. Hölder control of $v$, Caccioppoli and the Newton potential of $(1-\chi)\partial_av$ give Hölder control of every derivative of first order. Iterate the improved affine fit.

**CHECKED** In four dimensions a uniform $\eta$-Hölder modulus of the correction and a peak $m$ force squared $L^2$ mass $\gtrsim m^{2+4/\eta}$. This supplies the missing sup estimate. On scale $r$, squaring $r^{1+\alpha}/r^2$ and multiplying by $r^n$ gives the asserted power.

## Limits

**CITED** Weak Harnack, De Giorgi and, in the general-dimensional proof, Krylov–Safonov for $Y$. The $W^{2,2}$ norm alone does not control the sup in dimension four. Constants can deteriorate as $c\downarrow0$. This assumes a gradient bound and a scalar solution. I did not audit every reflected-face estimate or the coupled existence argument.

## Tried on

- **ARGUED** Yang–Mills (2026-12-28) — No direct use. Test a proposed scalar response equation by diagonalizing its principal symbol. Two independent varying axes or a lower eigenvalue tending to zero already defeat this estimate as stated. No suitable Wilson scalar identified.
