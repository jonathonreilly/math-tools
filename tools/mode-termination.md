---
name: Finite-distance extinction by alternating Fourier modes
does: End an evanescent Fourier mode with zero flux in finite distance while preserving an affine solution.
use_when: Ellipticity must survive a frequency cascade and a second field must be kept exact.
kind: counterexample
field: Unique continuation
status: proved
checked: CHECKED by Codex by direct angular differentiation and the geometric length and amplitude sums. Entry matching not rederived.
source: https://github.com/openai/math/blob/25d68c071b/preprints/Nonuniqueness-for-Bounded-Measurable-Scalar-Conductivities-in-Three-Dimensions-September-23-2026/paper.pdf §4.3, ending a single mode
found: 2026-12-22
---

## Statement

**PROVED** On a flat cylinder with coordinates $(t,x,y)$, the angles of period $2\pi$, start with $u=t$, $v=b e^{-\lambda t}\cos(kx)$, $k\ge1$ integral, $\lambda>0$, $b\ne0$, in a pure band. Take axial coefficient one, no mixed axial terms, active angular coefficient $\lambda^2/k^2$ and any fixed positive unused diagonal coefficient. There is a finite continuation with bounded uniformly positive symmetric block diagonal conductivity for which both functions solve the divergence equation, $u=t$ throughout, and $v$ and its gradient vanish at the terminal section. Zero extension of $v$ solves the weak equation. Bounds may depend on the initial ratio $\lambda/k$.

## Why it works

**PROVED** Normalize the initial sign. At frequency $p$ cross to $2p$ on the other axis on $|z|=|p(t-t_0)|\le L$ using amplitudes $b_j e^{-3z}, b_j e^{-z}$ and angular diagonal $9,1/4$. Turn the second on in the left outer half and the first off in the right outer half by smooth cutoffs on scale $L$. In a transition write the field $D\cos(\ell x)+J\cos(my)$ with the uncut stronger mode first. Residual $R\cos(my)$ has $|R|/(\ell^2D)+|J|/D\lesssim e^{-L}$ since the smaller amplitude is exponentially suppressed.

**CHECKED** Put $X=\ell x,Y=my$ and add only angular entries
\[
 H_{xy}=H_{yx}=\frac{2R\sin X\sin Y}{D\ell m},\qquad
 H_{xx}=\frac{R\cos X\cos Y}{D\ell^2}
 -\frac{2RJ\sin^2Y}{D^2\ell^2},\qquad H_{yy}=0 .
\]
The terms in $J\cos X\sin^2Y$ cancel. The rest is $-R(2\sin^2 X+\cos(2X))\cos Y=-R\cos Y$. Axial differentiation never hits this perturbation. Since $m/\ell\in\{2,1/2\}$ its norm stays small.

Between crossings use $r=-f'/f$ from $p/2$ to $3p$ at the new frequency $p$ with $0\le r'\le p^2/8$. The active entry $(r^2-r')/p^2$ lies in $[1/8,9]$. A slow initial connector matches the initial slope. The lengths sum like $\sum(2^jk)^{-1}$ while matching across connectors gives $b_{j+1}\le e^{-4L}b_j$. Choose $L$ large enough for ellipticity and $2e^{-4L}<1$. Thus even first derivatives vanish at accumulation. All intermediate normal fluxes match.

## Limits

The coefficient need not have bounded derivatives. This is a two-angle anisotropic construction. Passing to scalar media for specified responses requires the separate [Cauchy-pair lemma](scalar-cauchy.md). The paper also solves a preceding matching problem at gradient-dependent walls, beyond this entry.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22).** No direct use for decay. A strictly positive injective fixed transfer cannot annihilate a nonzero state in finitely many powers. Any analogous cascade would need a scale-dependent generator and a uniform cost estimate.
- **ARGUED · Sharp regularity for elliptic unique continuation (2026-12-22), untested.** Compare the connector's order-one changes on intervals of length $O(1/p)$ against a proposed modulus of continuity.
