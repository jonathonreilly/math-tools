---
name: Exact moment lift by rotating angular Gram factors
does: Combines angular pencils into one finite SDP by matching a single polarized pairing for each test.
use_when: A slice factorization has excess frequencies and can be rotated without changing its Gram matrix.
kind: construction
field: Semidefinite optimization
status: proved
checked: Codex checked unitarity, frequencies, the derivative argument and singular-block recovery
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-Exact-Semidefinite-Lift-of-a-Nonspectrahedral-Hyperbolicity-Cone-October-5-2026/Exact-Semidefinite-Lift-of-a-Nonspectrahedral-Hyperbolicity-Cone.pdf §§2–4, especially Degree-two matching
found: 2026-12-26
---

## Statement

**PROVED.** Use the real $3\times3$ quadratic matrix $Q_{ii}(y)=y_i^2+y_{i+1}^2$ cyclically, $Q_{ij}=-y_i y_j$ off diagonal, and polarization $Q(y,z)=(Q(y+z)-Q(y)-Q(z))/2$. Put $w=e^{i\theta}$, $c=\cos\theta,s=\sin\theta$, $Y=(\eta c,\eta s,\xi)$ and
\[
F=\eta U+\xi V,\quad
\sqrt2 U=\begin{pmatrix}-w^{-1}&-w\\sw^{-2}&sw^2\\cw^{-2}&-cw^2\end{pmatrix},
\quad \sqrt2 V=\begin{pmatrix}0&0\\i&i\\1&1\end{pmatrix}.
\]
Write $\widetilde F$ for the four real columns obtained by splitting each complex column into real and imaginary parts. Then $\widetilde F\widetilde F^T=Q(Y)$. For every real symmetric $3\times3$ matrix $S$ and $z$ off the third axis there exists a degree-two or lower trigonometric matrix $C$ of the same complex size with
\[
\widetilde C\widetilde C^T=Q(z),\qquad
\operatorname{Re}\operatorname{tr}(F^*SC)=\operatorname{tr}(SQ(Y,z))
\]
for all $\theta,\eta,\xi$.

Stack the four $[0,r^T;-r,0]$ with $r$ the columns of $\widetilde F$ into $B$. Let $L=[I_4\otimes X,B;B^T,Z]$ for symmetric $4\times4$ variables. The set of $(X,Z,Y)$ attainable with $L\succeq0$ is exactly the outputs $\Lambda(X,Z,Y)$ of linear functionals on homogeneous linear forms in $(X,Z,\eta,\xi)$ with trigonometric coefficients of degree at most 7, satisfying $\Lambda(q^TLq)\ge0$ for every real 20-vector of trigonometric polynomials of degree at most 2. This is one size-100 PSD test with 307 free coordinates.

## Why it works

Write $z=(\tau\cos\alpha,\tau\sin\alpha,\rho)$ with $\tau>0$. Let $R=\tau U(\alpha)+\rho V$, $N=SR$, $v=N_3-iN_2$ (rows), $g=v_1+\bar v_2$, $h=v_1-\bar v_2$, $d=|g|^2+|h|^2$, $\kappa=e^{2i\alpha}w^{-2}$. Set
\[
C=R\begin{pmatrix}a&b\\-\bar b&\bar a\end{pmatrix},\quad
(a,\bar b)=d^{-1}(|g|^2+|h|^2\kappa,gh(1-\kappa)),
\]
using the identity rotation for $d=0$. **CHECKED** the squared numerator norms sum to $d^2$. The rotated row has sum with conjugate second component $g$ and difference $h\kappa$. The cubic term becomes $w^3h\kappa$, other terms use $w$ times frequencies $0,-2$ inside a real part. The $V$ pairing stays constant. The $U$ pairing now has only frequency one and matches value and derivative at $\alpha$ since both $R$ and $V$ pair to zero with $C'(\alpha)$.

For a feasible functional take $J=[u',-u_0 I_3]$, $u=(u_0,u')$, $D$ symmetric, $S=JDJ^T$. Use $q$ with upper blocks $-DJ^T\widetilde C_j$ and last block $u$. Writing outputs as $X_*,Z_*,y_*$ gives
\[
u^TZ_*u+\operatorname{tr}(JDX_*DJ^T Q(z))-2\operatorname{tr}(SQ(y_*,z))\ge0.
\]
Extend this scalar inequality to all $z$ and set $z=y_*$. Constant tests give $X_*\succeq0$. Taking $D=t vv^T$ for $v\in\ker X_*$ and both signs forces the range condition on each block. Taking $D=X_*^\dagger$ gives the remaining Schur inequality. Evaluation proves the reverse implication.

## Limits

The rotation depends on the test $S$. Requiring one factor for all pairings loses the freedom that lowers the frequencies. The size count is $20(2\cdot2+1)$ with $22(2\cdot7+1)-23$ free moments. Arbitrary feasible functionals need no representing measure.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, untested. Try matching a polarized character test after a change of frame on a single SU(2) boundary link. Reject a uniform finite closure if tensoring the boundary representation forces uncancelled higher spins, or if the same calculation works on a scalar circle without any noncommuting input. An exact local lift alone gives no pressure estimate.
