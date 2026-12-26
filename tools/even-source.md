---
name: Sharp normal derivative bound by removing an even source
does: Control an odd derivative by mass on one fixed normal interval even when the positive source has no global growth bound.
use_when: The linearized equation has tangential translation symmetry, reflection symmetry and an explicit normal operator.
kind: bound
field: Elliptic PDE
status: proved
checked: Codex checked the separated modes, mass and tangent inequality, and failure of sharp finite truncation. The nonlinear compactness estimates were not replayed.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/De-Giorgis-conjecture-in-dimension-eight-September-26-2026/article.pdf Part II §§5.4–5.6, small-defect limit, positive decomposition and normal defect mass
found: 2026-12-26
---

## Statement

**PROVED** Write \(s\) for the last coordinate on \(\mathbb R^n\), \(G(s)=\operatorname{sech}^2(s/\sqrt2)\), \(\sigma=\int G^2=4\sqrt2/3\). Let smooth \(F\ge0\) satisfy \((-\Delta+2-G)F=S\) everywhere, with \(S\ge0\) smooth and even in \(s\). Then
\[
 \frac{|\partial_s F(0)|}{2}\le
 \frac{1}{2\sqrt2\,\sigma}\int_\mathbb R G^2(s)F(0,s)\,ds .
\]
For each \(c>1/(2\sqrt2)\), replacing that constant by \(c\) permits restriction to \([-P,P]\) for one finite \(P(c)\) working for every such \(F,S\).

## Why it works

Exhaust by centered balls with zero Dirichlet data and source \(S\). The solutions increase and stay between zero and \(F\) by comparison. Their limit is even and contributes mass but no derivative. The remainder is nonnegative and homogeneous. Normalize nonzero remainders to one at zero. Harnack and elliptic estimates give a compact convex set in the local smooth topology. A tangential translate is bounded above by a fixed multiple of the original. For an extreme point subtract a sufficiently small multiple of the translate and normalize both summands. Extremality forces proportionality, hence the tangential factor is \(e^{b\cdot x'}\).

**CHECKED** With \(y=s/\sqrt2\) the ODE is \(-f''-2\operatorname{sech}^2 y\,f=-a^2f\), \(a^2=4-2|b|^2\). The positive ground-state transform tested on cutoffs of \(\operatorname{sech}y\) gives \(a^2\ge1\). For \(1<a\le2\) the solutions \(e^{\pm ay}(a\mp\tanh y)\) form a basis. Positivity at each end requires nonnegative coefficients. At \(a=1\) the only positive ray is \(\operatorname{sech}y\), since the second solution changes sign and dominates at both ends.

For the plus mode set \(M(a)=\tfrac34\int e^{ay}\operatorname{sech}^4 y\,dy\). Integration by parts gives normalized mass \(3aM(a)/4\) and derivative \((a^2-1)/\sqrt2\). Substituting \(t=(1+\tanh y)/2\) gives \(M(2)=2,\ M'(2)=3/2\). By convexity
\[
 M(a)\ge3a/2-1\ge 4(a-1/a)/3
\]
since the last difference is \((a-2)(a-4)/(6a)\). This gives the claimed sharp constant. The normalized modes have weighted tails bounded by \(Ce^{-2|y|}\) in \(y\) and uniformly positive total mass. Truncate with slack **before** extending the two continuous linear inequalities to the closed convex hull by Krein–Milman.

## Limits

The \(a=2\) mode attains equality and loses positive mass at every finite truncation. An odd component of the source can contribute to the derivative. **PROVED** For entire \(-1<v<1,\ \Delta v=v^3-v\), define \(U=\sqrt2\,\operatorname{arctanh}v,\ D=1-|\nabla U|^2\). At a zero with \(0<D<\delta(n,c)\), the paper obtains \(|H|\le(c/\sigma)\int_{-P}^P(1-v^2)^3D\,ds\) along its normal, where \(H\) is the sum of principal curvatures. Indeed the normalized Hessian limit is tangential and independent of \(s\), making the source even. I did not reprove that compactness step.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26), no direct use seen. Reflection positivity alone gives neither the sign of the source nor its evenness in a scalar equation. For stable Allen–Cahn layers with a different double well, check the normal ground state and maximize the analogous mode ratio before attempting a geometric rigidity proof.
