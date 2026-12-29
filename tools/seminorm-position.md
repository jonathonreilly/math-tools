---
name: Affine position through singular seminorms
does: Represent a support functional by gradients and choose determinant-one coordinates eliminating degree two of the optimized norm power.
use_when: A bilinear estimate needs one input in isotropic position but transforming the measure changes its optimizing body.
kind: construction
field: Convex geometry
status: proved
checked: CHECKED by Codex, both Wulff inequalities, rank-changing limit, missing-direction constant and projected fixed point
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Pettys-projection-volume-conjecture-in-dimensions-at-least-four-September-24-2026/paper.pdf §2 gauge variation and §5, especially continuity and affine position
found: 2026-12-26
---

## Statement

**PROVED** Let \(\eta\) be a finite positive Borel measure of bounded spanning support in \(\mathbb R^n,\ n\ge4\). Take \(k=1\) for \(n=4\) and \(k=2\) for \(n\ge5\). Write \(E\) for uniform probability on the sphere. For nonzero symmetric \(A\ge0\), use symmetric convex bodies \(L=-L\) with relative interior in \(V=\operatorname{ran} A\). Write \(h_L(x)=\sup_{y\in L} x\cdot y,\ \tau_A(L)=\int h_L(Ax)d\eta(x)\), and \(g_L(u)=\inf\{t>0:P_Vu\in tL\}\). Minimize \(E\log g_L\) for \(k=1\), or \(Eg_L\) for \(k=2\), under \(\tau_A(L)=1\). The unique optimizing gauge \(g_A\) varies uniformly continuously on the trace-one domain in spherical sup norm.

For some positive definite \(A\) with determinant one,
\[
 E[g_A^k uu^t]=I\,E[g_A^k]/n .
\]
For **every** positive definite \(A\), any dilate \(L\) of its optimizer with gauge \(g\), and every even continuous positively one-homogeneous \(\phi\),
\[
 \int\phi(Ax)\,d\eta(x)
 =\frac{\tau_A(L)}{Eg^{k-1}} E\phi(g^{k-1}\nabla g).
\]
The gradient is ambient, taken almost everywhere. The measure can have atoms.

## Why it works

**PROVED** The norm \(\int|y\cdot Ax|d\eta\) bounds feasible bodies on \(V\). For \(R=\max g\), some unit \(e\) gives \(g(u)\ge R|u\cdot e|\) by supporting the gauge. Comparison with a normalized ball bounds \(R\), hence the Lipschitz constant and inverse inradius. Compactness gives existence. Minkowski interpolation preserves the constraint, dominates linear interpolation of the radial functions and gives strict convexity of the objective through \(-\log r\) or \(1/r\).

**CHECKED** For the representation, take the Wulff intersection \(W_t\) of half spaces \(y\cdot v\le h_L(v)+t\phi(v)\) for all unit \(v\). With \(I_\phi=\int\phi(Ax)d\eta\), one has \(\tau_A(W_t)\le\tau_A(L)+t I_\phi\) for both signs of small \(t\). Thus the objective on \((\tau_A(L)+tI_\phi)g_{W_t}\) is minimized at zero. The gauge is a maximum of \(u\cdot v/(h_L(v)+t\phi(v))\). Differentiability in \(u\) makes the active vector \(v/h_L(v)=\nabla g(u)\) unique. Differentiating gives \(-g\phi(\nabla g)\) with uniformly bounded difference quotients. Set the two-sided objective derivative to zero.

At a rank change, normalized balls and \(R\ge\int |Ax|d\eta\) bound \(R\) away from zero and infinity along the sequence. The coordinate lower bound gives uniform integrability of log by its squared moment. For a uniform limit \(g\), test strict sublevel points and apply Fatou to get \(\int h_{\{g\le1\}}(Ax)d\eta\le1\). Its closed projection onto \(V\) is bounded by the norm above. Its normalized gauge is at most \(g\). Conversely compare to the limiting optimizer thickened by a radius-\(r\) ball in \(V^\perp\), projecting this full body into each approaching range, then send \(r\) to infinity. The objectives agree and uniqueness identifies \(g=g_A\).

Set \(F=E[g_A^kuu^t]/Eg_A^k-I/n\). In a missing unit direction, weighting a standard Gaussian by \(g_A^k\) leaves that coordinate's second moment one by independence. Dividing by the weighted radial moment \(n+k\) gives \(F|_{\ker A}=-kI/[n(n+k)]\), with zero cross block by reflection. Thus \(A-\epsilon F\) stays feasible for small positive \(\epsilon\). **CITED** Brouwer gives a fixed point of nearest trace-one PSD projection of \(A-F\). The projection condition with competitor \(A-\epsilon F\) forces \(F=0\), excluding singularity. Rescale using \(g_{aA}=a g_A\).

## Limits

**CHECKED** This cancels traceless quadratics on one side of a pairing under \(x\mapsto Ax,\ y\mapsto A^{-1}y\). Simultaneous positioning is not supplied. Missing spanning directions destroy coercivity. No quantitative condition number follows here.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26) · No direct use. Reweighting two endpoint feature spaces contragrediently preserves dot products but generally changes the Hilbert norms in the transfer trace. Check invariance of the purity before using any such normalization.
- **ARGUED** Affine isoperimetry (2026-12-26) · Worked in §6 with [spherical-sign](spherical-sign.md). For a different homogeneous energy first compute its missing-direction moment. A value at or above \(1/n\) removes this inward-pointing argument.
