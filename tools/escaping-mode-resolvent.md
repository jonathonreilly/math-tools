---
name: Volterra inversion for mass escaping to high modes
does: Turns many possible high-frequency initial states into one positive-time forcing kernel.
use_when: A common diffusion amplitude is fixed by a renormalized sum of mode squares.
kind: multiscale
field: Stochastic processes and critical dynamics
status: proved
checked: Codex checked the causal boundary mass, pole signs, transform scaling and escape estimates by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Universality-of-critical-quench-autocorrelations-in-the-Sherrington-Kirkpatrick-model-October-5-2026/main.pdf §6, scalar constraint equation, resolvent kernels and escaping seeds
found: 2026-12-22
---

## Statement

**PROVED.** Let $D>0$ and $r_i>0$ with $r_i\asymp i^{2/3}$. Write $E_i(t)=1_{t\ge0}e^{-2r_it}$, $L=\sum_i E_i/r_i$, and use causal convolution. Then $(D\delta_0+L')*K=\delta_0$ for a positive decreasing smooth kernel on positive times with
\[
 \widehat K(z)=(D+z\widehat L(z))^{-1},\quad
 K(t)\asymp t^{-1/2},\quad |K'(t)|\lesssim t^{-3/2},\quad
 K_i(t):=(K*E_i)(t)\lesssim\frac{\sqrt t}{1+r_it}\quad(0<t\le1).
\]
For a sequence of random initial vectors $y$ with $\sum_i p_i=1$, $p_i=y_i^2/(2r_i)$, assume $p_i\to0$ in probability for each fixed $i$. Then $\sum_i y_i^2 K_i(t)\to K(t)$ uniformly in probability on positive compact subintervals of $(0,1]$. With independent Brownian motions in a common filtration, $y$ measurable initially and progressive $|q(v)|\le C v^{-1/4}$, the series
$\sum_i\int_0^t K_i(t-v)q(v)e^{-r_iv}y_i\,dW_i(v)$
tends to zero in $L^2$ at fixed $0<t\le1$, uniformly in such $q$ for fixed $C$.

## Why it works

**CHECKED.** At finite order $L_N'=(\sum_{i\le N}r_i^{-1})\delta_0-2\sum_{i\le N}E_i$. This boundary mass cancels the divergent centering in the squared-mode equations. The transform denominator $D+\sum z/[r_i(z+2r_i)]$ has derivative $\sum 2/(z+2r_i)^2$. Its zeros interlace the distinct negative poles, so the inverse has positive residues. Pass to positive mixtures of exponentials by compactness with weight $(1+a)^{-1}$ on rates $a$. Splitting at $r_i=z$ gives growth $\asymp\sqrt z$ of the denominator for $z\ge1$, eliminating any instantaneous term in the inverse. Monotonicity bounds $tK(t)$ by $e\widehat K(1/t)$. For the reverse, take $\widehat K(\eta/t)$ with small fixed $\eta$, subtract the $O(\sqrt t)$ initial integral and bound the tail by $tK(t)/\eta$.

Splitting the convolution at $t/2$ gives the $K_i$ bound. The kernels $2r_iE_i$ approximate the identity away from zero. Split the convex combination into finitely many and escaping indices. For the noise, Itô isometry leaves a constant times the integral of $v^{-1/2}E\sum p_i r_i K_i(t-v)^2$. The summands after removing $p_i$ are bounded and tend to zero for $v<t$.

## Limits

The paper still needs a stopped coupling for uniqueness of the nonlinear entrance. I checked neither that entire coupling nor its measurable selection. Convergence at time zero does not follow. Without $\sum r_i^{-2}<\infty$, even local integrability of this $L$ fails.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22) · no direct use.** The three-dimensional spatial Laplacian has the right counting power in the free model. An invariant constraint with a single common amplitude has no identified counterpart. The free abelian counting test rules out using that exponent alone for a gap.
- **ARGUED · Critical quench universality (2026-12-22) · untested for other spectra.** First test summability of the squared inverse rates and whether all normalized high-mode responses converge to one kernel.
