---
name: Realizing an optimal Stein metric by a rational extremal
does: Turn the optimal similarity of a stable matrix to a contraction into one rational matrix function attaining its cost.
use_when: A similarity bound is given by a matrix inequality and an explicit test attaining it is needed.
kind: construction
field: Operator theory and interpolation
status: proved
checked: Codex checked the dual signs, endpoint normalization, vectorization and positive disk density by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-complete-Crouzeix-theorem-September-23-2026/paper.pdf §§1–2, 4–5
found: 2026-12-22
---

## Statement

**PROVED** (the disk form of §2). For a complex \(n\times n\) matrix \(T\) with spectral radius \(<1\), minimize \(\tau\) subject to \(I\le H\le\tau I,\ T^*HT\le H\). Write \(\kappa=\sqrt{\min\tau},\ S=H^{1/2},\ D=STS^{-1}\) at any optimum. Then \(\kappa\) is the least similarity condition number to a contraction. If \(\kappa>1\), there are \(n\times n\) matrices of Hilbert–Schmidt norm one, \(X,Y\), with \(SX=\kappa X,\ SY=Y,\ X^*Y=0\), and a rational \(n\times n\) function \(F\) analytic near the closed disk and contractive on it, with
\[
 F[D]\operatorname{vec}X=\operatorname{vec}Y,\qquad
 F[T]\operatorname{vec}X=\kappa\operatorname{vec}Y .
\]
Here \(\operatorname{vec}X=\sum X e_j\otimes e_j\), and \(z^k B\) acts as \(T^k\otimes B\) at \(T\).

**PROVED** (§§1, 3–5). If \(T=f(A)\) for a conformal bijection of a bounded convex domain \(\Omega\) with regular analytic Jordan boundary onto the disk, with \(W(A)\subset\Omega\), then \(\kappa\le2\). For all finite matrix sizes and \(v\) analytic near \(\overline\Omega\), a single positive density gives
\[
 v[SAS^{-1}]=\int_{\mathbb T}
 \big[(I-D/\zeta)^{-1}+(I-D/\zeta)^{-*}-I\big]\otimes v(f^{-1}(\zeta))\,d\sigma(\zeta),
\]
with angular probability \(\sigma\). In particular \(\|F[T]\|=\kappa\) for the extremal above, using the disk density even for a general stable \(T\).

## Why it works

**CHECKED** by hand. A large multiple of \(\sum T^{*j}T^j\) gives strict feasibility. Compact sublevels give attainment. Rescale a candidate similarity's Gram matrix to minimum eigenvalue one to see optimality. The Lagrangian
\(\tau-\operatorname{tr}(Y_0(H-I)+X_0(\tau I-H)+Z_0(H-T^*HT))\)
with positive semidefinite multipliers gives
\[
 X_0-Y_0=Z_0-TZ_0T^*,\quad \operatorname{tr}X_0=1,\quad
 \operatorname{tr}Y_0=\kappa^2 .
\]
Separation gives attainment of the dual and zero slack products. Thus \(X_0,Y_0\) live on the upper and lower endpoints. Conjugate all three by \(S/\kappa\), obtaining \(XX^*,YY^*,LL^*\) respectively. Now \([L\ Y]\) and \([DL\ X]\) have identical row Grams. Extend the isometry to get \([L\ Y]=[DL\ X]U\), with \(U\) unitary in blocks \(a,b,c,d\) in row order. Iterating \(L=DLa+Xc\) in \(Y=DLb+Xd\) gives
\[
 F(z)=(d+zc(I-za)^{-1}b)^{\mathsf T}.
\]
The ordinary transpose implements right multiplication on vectorized matrices. Apply \(U\) to \((zv,e)\), \(v=(I-za)^{-1}be\), to see contractivity. Bounded rational entries have removable boundary poles. Congruence by \(I-D/\zeta\) reduces positivity of the disk density to \(I-D^*D\). Its Fourier moments are \(D^k\), including \(I\) at zero.

## Limits

The bound two uses the extra numerical-range geometry. **PROVED** in the paper by comparing two positive density systems. Equality in the disk compression gives both orders of multiplication, and \(X^*Y=0\) kills the entire matrix mean of the cross density. Opposite Fourier parts then separate in the original resolvent block. I checked the order and mean identities, not every conformal projection step. General stable \(T=tE_{12}\) needs \(\kappa\ge |t|\). At spectral radius one the continuous density can fail.

## Tried on

- **ARGUED — Yang–Mills (2026-12-22), failed for self-adjoint transfer.** A stable normalized self-adjoint restriction already has \(H=I\), even when its gap tends to zero. For a nonnormal block recursion this instead supplies a witness against a proposed uniform similarity cost. Test a rank-two shear before attempting a cutoff limit.
- **ARGUED — similarity problems (2026-12-22), open as a transfer.** A finite-section obstruction to uniform similarity would now give explicit matrix tests. Check that the sections preserve functional calculus before inferring an infinite-dimensional obstruction.
