---
name: A signed primitive for the retarded Lorentz force
does: Combine source acceleration and transport into a total derivative and two terms with no inverse source angle.
use_when: A receiver sees a nearly lightlike source and separate absolute bounds on the two field kernels are too singular.
kind: bound
field: Relativistic kinetic theory
status: proved
checked: CHECKED by Codex by differentiating the cone constraint, collecting coefficients and checking a stationary receiver.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Global-classical-solutions-of-the-three-dimensional-relativistic-Vlasov-Maxwell-system-September-23-2026/paper.pdf §§6.1–6.4, source-trajectory identity and weighted integration (cancellation.tex)
found: 2026-12-22
---

## Statement

PROVED. Let $X(t),Y(s)$ be $C^2$ curves in three-space with speeds strictly below one, on a branch $r=t-s=|X(t)-Y(s)|>0$. Write $n=(X-Y)/r$, $a=X_t$, $u=Y_s$, $q^{-2}=1-|u|^2$, $Q^{-2}=1-|a|^2$, $d=1-n\cdot u$, $D=1-n\cdot a$, $e=1-a\cdot u$. Define $H=I+na^T/D$, $g=(u-n)/d$, $k=u-ne/D$. With prime denoting total differentiation in $s$ and $\partial_s^{(u)}$ varying only $u$,
$$
 -\frac{H}{r}\partial_s^{(u)}g-\frac{Hg}{r^2q^2d}
 =-\left(\frac{k}{rd}\right)'
 +\frac{e}{r^2D^2}\left(\frac{n}{Q^2D}-a\right)
 +\frac{n(a_t\cdot k)}{rD^2}.
$$
This is in source time with the common field constant omitted.

## Why it works

CHECKED. The light-cone relation gives $t'=d/D$, $N=rn'=(d/D)(a-n)+n-u$ and $Hg=k/d$. In differentiating $k$, the receiver contribution is $n(a_t\cdot k)d/D^2$. The angular and radial terms combine with transport through $N\cdot u-d r'-q^{-2}=-ed/D$. Substitution leaves the displayed residual. With a stationary receiver and source the derivative vanishes and both sides are $n/r^2$.

Integrate the derivative against a smooth selection of bins before taking norms. Factor out its common primitive. The derivative of the selected sum equals minus the derivative of the complementary sum, so only their interface costs anything.

## Limits

The primitive still contains $1/d$. Control the entry boundary, cutoff transition, receiver acceleration and time ramps. A moving projection adds its derivative as well. This check did not reconstruct the Maxwell representation or the complete occupation estimates.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, no direct use. Euclidean Wilson weights have no source-time light cone. A candidate integration-by-parts analogue must first exhibit a common primitive on both sides of a cutoff. Differentiating two separately bounded kernels gives no cancellation.
- Einstein–Vlasov large-data evolution (2026-12-22) — ARGUED, untested as a local redshift estimate only. Curvature tails and multiple null paths invalidate the flat identity without further estimates.
