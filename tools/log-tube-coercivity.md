---
name: Dimension-sensitive coercivity on logarithmic convex tubes
does: Derive a uniform Dirichlet inequality on the log base of an affine-stationary convex tube and exclude polynomial cell growth.
use_when: Two drift identities carry a mixed term and the geometry is controlled only after separate affine normalizations.
kind: decay-and-gaps
field: Affine differential geometry
status: proved
checked: Codex checked the drift cancellation, dimension threshold, shell iteration and interpolation exponents. Interior regularity and the full cell estimate were not replayed.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-affine-Bernstein-theorem-in-dimensions-three-through-nine-September-24-2026/main.pdf §§3–5, cap identity, logarithmic inequality and cell bound
found: 2026-12-22
---

## Statement

**PROVED.** Suppose $3\le n\le9$, $2\le k\le n$, $m=n+1-k$. Let a closed full-dimensional convex body in $\mathbb R_s^k\times\mathbb R_y^m$ (possibly unbounded) have smooth boundary with positive second fundamental form stationary for affine area, locally $\int(\det D^2u)^{1/(n+2)}dx$ in graph coordinates. Above an open box $\mathcal B\subset(0,\infty)^k$ require each transverse fiber compact with zero interior to it. Let $h(s,e)$ be its support function on $S^{m-1}$, $B=-D_s^2h$, $R=\nabla_S^2h+hI$. Set
\[
 d\mu=h^{-n/2}\sqrt{\det B\det R}\,ds\,d\omega,\qquad
 d\sigma=\left(1+\sum_i h(B^{-1})_{ii}/s_i^2\right)d\mu.
\]
For $m=1$ use counting measure and empty angular determinant one. Every smooth compactly supported $\varphi$ on $\log\mathcal B$ satisfies
\[
 \int\varphi(\log s)^2\,d\sigma\le C_n\int|\nabla_{\mathbb R^k}\varphi(\log s)|^2\,d\sigma .
\]
The constant is independent of fiber shapes and box size.

## Why it works

**PROVED.** In the support parametrization $Y=he+\nabla_S h$, the second form for conormal $(D_sh,-e)$ is $\operatorname{diag}(B,R)$. Normalize by $h$. Use its dual norms below. Write $p=D_s\log h$, $f=\log((\det B/\det R)^{1/(n+2)}/h)$, $d=D_sf$, $d_e=\nabla_S f$. In the Euler equation integrate by parts with the divergence-free cofactors of $B,R$. Subtracting twice the integrated $\log h$ equation cancels the $p\cdot d$ term in the difference. Add $2\lambda/n$ times this difference to the $\log h$ equation to get
\[
 \int v^2\left[k-2\lambda+(n+1-2\lambda)|p|^2+
 \tfrac{n+2}2\langle p,d\rangle+\lambda(|d|^2+|d_e|^2)\right]d\mu
 =\int v\langle D_sv,(2-8\lambda/n)p-(4\lambda/n)d\rangle d\mu .
\]
**CHECKED.** For $\lambda=15/16$ the constant is at least $1/8$ and the paired determinant $(-8n^2+88n-137)/128$ is at least $7/128$. Absorb the right side. Testing $hB^{-1}:D_s^2\log s_i=-|D_s\log s_i|^2$ by $v^2$ and integrating by parts costs the controlled drift $np+(n+2)d/2$. This yields the left weight. Use $v=\varphi(\log s)$ and Cauchy–Schwarz for the right weight.

Cutoffs across unit shells force $\sigma(Q_{l+1})\ge(1+c_n)\sigma(Q_l)$ for concentric log boxes with available room. A fixed positive starting mass and uniform per-cell upper bounds contradict this on a single sufficiently large finite box. One may choose the smooth approximant *after* choosing the box. For the inverse-Hessian cost the paper interpolates $I_0\operatorname{tr} B^{-1}$ controlled by a [cap test](affine-cap.md) and $\det B\operatorname{tr} B^{-1}$ controlled by principal minors. Here $I_0=(\det B)^{1/(n+2)}(\det R)^{(n+1)/(n+2)}$ and the first weight is $(n+2)/(2n+2)$, giving both determinant powers $1/2$.

## Limits

**CHECKED.** For $n=10,k=2$, a positive constant requires $\lambda<1$. At $\lambda=1$ the determinant is zero and below one it is negative for positive $\lambda$, since its derivative is $11-4\lambda>0$. This obstruction is to the multiplier choice. The [radial construction](cooperative-radial-box.md) is separate evidence at the threshold.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), worth a structural test.** Look for two exact integrated identities on a long interval of log scales with a common positive measure comparable to the defect, then test the paired determinant and a unit-shell cutoff. If both the measure and inequality also hold for a persistent abelian mode, the proposed uniform estimate has failed. No such pair is established. A bound at one microscopic shell cannot supply the required uniform cell bounds.
