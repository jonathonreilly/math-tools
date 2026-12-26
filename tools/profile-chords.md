---
name: One-sided interpolation for optimized slice profiles
does: Certify positivity between finitely many knots without differentiating through a changing minimizer.
use_when: A lower bound is an integral of switching branches plus an infimum, and its smallest margin occurs near a switch.
kind: computation-to-proof
field: Geometric analysis
status: proved
checked: Codex rederived the layer-cake bound and independently certified 23 intervals using chord integration and Lean 4.33.1 kernel arithmetic. Real analysis is by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Isoperimetric-Conjecture-for-the-Cubic-Flat-Three-Torus-September-24-2026/article.pdf §6 and Appendix B, layer cake, gain and interpolation
found: 2026-12-22
---

## Statement

**PROVED.** Write $f$ on $[a,b]$ as an affine term plus a positive weighted integral of branches and a finite-valued pointwise infimum of a nonempty family of functions. Assume the integral is finite and subtracting $K_\omega h^2/2$ makes each integrand concave, with integrable bounds $K_\omega$. Suppose subtracting the same $K_*h^2/2$ makes every candidate of the infimum concave. Then with $K=K_*+\int K_\omega\,d\mu\ge0$,
\[
 f(h)\ge\min(f(a),f(b))-K(b-a)^2/8.
\]
Piecewise $C^2$ continuous functions with finitely many switches qualify if the smooth second derivatives are bounded above as indicated and the first derivatives jump only downward. For a minimum, check the curvature only on the active pieces.

**PROVED, arithmetic independently CHECKED.** For the functions of [nested slice calibration](nested-slice-flux.md), $B(h)$ has upper second derivative $2/a^2$ on $[a,b]\subset[.64,2.25]$. On $[1.02,1.62]$ add
\[
 S(h)=\inf_{y\ge0}\{\ell y^2+C_0(h)\min(.21,(P(h)-Q(h)y)_+)^3\}.
\]
There $B+S$ has upper second derivative $2.4$. Use $B$ alone outside this interval. The resulting lower bound is at least $9/100000$ throughout.

## Why it works

**CHECKED.** Intersect hypographs after subtracting the quadratic. Concavity gives the chord minus $K(h-a)(b-h)/2$. For the baseline, put $\rho(k)=2k/(k+\sqrt{k^2+4/\pi})$ and $W=-G'$ on $[0,D]$. Inverting the three sublevel restrictions on $hv/p_*(v)$ gives
\[
 B+1=\lambda h/\pi+\ell\rho(1/h)+\int_0^D W(X)
 \min\{\pi(X/h)^2,X/h,\rho(X/h)\}\,dX.
\]
The quadratic branch is active only for $X/h\le1/\pi$. The linear branch ends at $1-1/\pi$. For the last branch use concavity of $\rho$ and $k\rho'(k)\le1$. This bounds all active second derivatives by $2/a^2$, with downward slope jumps and total weight $\ell+\int W=1$.

**PROVED.** For fixed $y$, where $0<w=P-Qy<.21$, use $-.50<w'<.34$, $w''<.8$, $0<C_0\le.36$, $0\le C_0'\le1.08$, $C_0''\le2.16$ on smooth pieces. The product rule bounds $(C_0w^3)''$ by $.4$. The cap and the minima in $P,C_0$ give no upward derivative jumps. Taking the infimum preserves this bound.

**CHECKED.** At each knot the minimizing cost equals $\min(C_0(.21)^3,\ell((P-w_*)/Q)^2+C_0w_*^3)$ with $w_*=2P/(1+\sqrt{1+6C_0Q^2P/\ell})$. This is the uncapped critical point. If infeasible it already costs more than the cap. To evaluate $B$, replace $\rho$ on the last branch by twelve lower chords and integrate them exactly using moments of $W$. The [derivation](../work/openai/b23/verification.md) and [Lean arithmetic](../work/openai/b23/Nesting.lean) give the bounds independently of the source knot table.

## Limits

**CHECKED.** Upward jumps can create arbitrarily deep V-shaped minima with zero curvature on both sides. The kernel covers finite integer comparisons. The passage through real integration, curvature estimates and the surface geometry has no kernel proof here.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), worth testing.** Certify a continuum of couplings only after a uniform upper curvature bound for a lower slack such as $.01-\Phi_2$. Direct differentiation gives a difference of two action variances with extensive terms. First test whether their signed cancellation is bounded on each fixed physical interval. A grid growing with the cutoff fails the purpose of this method.
