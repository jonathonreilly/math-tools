---
name: Self-consistent heat-potential contacts
does: Convert a signed measure of positive mass into a positive measure concentrated at chosen stopping scales.
use_when: The sign after smoothing is unreliable and a comparison can use an integrated sign along the scale variable.
kind: multiscale
field: Geometric measure theory
status: proved
checked: Codex rederived the sign, compactness and side-boundary arguments and tested a three-mode failure of pointwise propagation.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Almost-everywhere-regularity-of-stationary-integral-varifolds-September-23-2026/paper.pdf §4.1, contact measure lemma
found: 2026-12-22
---

## Statement

**PROVED.** On a flat torus $X$ set $P_s=e^{s^2\Delta/2}$, acting also on measures. Let $0<a<b$ and $D\subset X\times[a,\infty)$ be closed, upward closed on each vertical and contain $X\times[b,\infty)$. Form $K=D\setminus\operatorname{int}D$, taking interior in $X\times(0,\infty)$. Include vertical sides. For any finite signed Borel measure $f$ of total mass $M>0$, there is a probability $\sigma$ on $K$ with $h=M(\pi_X)_*\sigma$. At **every** $(x,u)$ in its support,
\[
 P_u(f-h)(x)\ge0,\qquad
 \int_u^s v^2 P_v(f-h)(x)\,d\log v\ge0\quad (s\ge u).
\]
Thus one can charge all of $M$ to points with both inequalities. To bound a signed integral, subtract a proposed error measure first and suppose the remainder has positive mass.

## Why it works

**PROVED.** For each trial probability take the mean-zero potential
$b_\sigma=P_s(-\Delta)^{-1}(f-M(\pi_X)_*\sigma)$. On finite nets of $K$ apply Brouwer (CITED) to the map assigning weights proportional to $\exp(\gamma b_\sigma)$. Take $\gamma\to\infty$ first. A point below the maximum by $\delta$ has weight at most $e^{-\gamma\delta/2}$ eventually. Then refine the net. Smoothness for $s\ge a$ gives uniform convergence of potentials under weak convergence, so $\sigma$ lives on its own maximizers. In heat time $t=s^2/2$, maximize $b_\sigma-\epsilon t$ on $D$ truncated above $b$. An interior spatial maximum away from $K$ would have nonnegative backward time derivative and nonpositive Laplacian, impossible even at the truncation. Send $\epsilon$ to zero.

**CHECKED.** The kernel on the compact product admits uniform finite-rank approximation, justifying the moving maxima. On each outward vertical the initial value dominates every later one. Differentiation of a nonconstant Fourier mode cancels the inverse eigenvalue and gives $\partial_{\log s}b=-s^2P_s(f-h)$. The right derivative and the total drop give the two conclusions separately.

## Limits

**CHECKED.** A drop from the start need not be monotone. For an actual example take $D$ the full cylinder and start with $b(x,t_0)=-\cos x+3\cos 2x+2\cos 3x$. With $t_0=a^2/2$, the difference $b(0,t_0)-b(x,t_0)$ equals $(1-c)(8c^2+14c+7)$ for $c=\cos x$, strictly positive for $c<1$. Take $\sigma=\delta_{(0,a)}$ and $f=h-\Delta e^{-t_0\Delta} b(\cdot,t_0)\,dx$ using only these three modes. The slow negative first harmonic makes the time derivative at zero positive eventually. The construction controls neither the variation of $f$ nor how many contacts lie at the bottom. The geometric application needs extra estimates for both.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), open.** On a finite torus distribute the signed difference of two plaquette responses over coarse blocks. Translation invariance makes the unconditioned spatial density constant, so this direct version fails immediately. A nonconstant source would require a marked seam with an exact integral identity. Reject it if removing the seam costs its lattice area or if the argument uses only positivity shared by the abelian theory.
