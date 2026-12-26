---
name: Removing a radial heat mode by a divergence identity
does: Get annular decay for the oscillation and recover derivatives of the spherical mean from a constrained tensor.
use_when: An inverse-square harmonic term blocks decay on a four-dimensional neck and a first-order conservation law survives.
kind: decay-and-gaps
field: Parabolic geometric analysis
status: proved
checked: Codex verified the radial exponents and component recovery, including a surviving constant tensor. Curved neck error bounds were not replayed.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Bounded-scalar-curvature-and-smooth-extension-of-four-dimensional-Ricci-flow-September-24-2026/paper.pdf §4, spherical projection and mean derivative lemmas
found: 2026-12-22
---

## Statement

**PROVED.** On a Euclidean four-annulus subtract the angular mean of each Cartesian component by $P$. For smooth $PZ=Z$ of compact time support set $E=(\partial_\tau-\Delta)Z$ and $z(s)=\|\|Z(s,\omega,\tau)\|_{L^2(S^3)}\|_{L^p_\tau}$, $1<p\le2$. Distributionally,
\[
 -z''-3z'/s+3z/s^2\le \|\|E(s,\omega,\tau)\|_{L^2(S^3)}\|_{L^p_\tau}.
\]
For $p=2$ a Hilbert direct sum in common radii is allowed. Separately for any smooth symmetric tensor $T$, let $S=T-I\operatorname{tr}T/2$, $\mathcal E_j=\partial_i S_{ij}$ (summed $i$). At each unit direction $n$,
\[
 n_i\overline S'_{ij}(s)=\mathcal E_j(sn)-\partial_i(PS)_{ij}(sn).
\]
Thus all positive radial derivatives of the mean follow from oscillation derivatives and the divergence error. For $T$ a spatially constant multiple of Ricci, the curved divergence vanishes after curved trace reversal by contracted Bianchi. Flat divergence then costs a metric perturbation and its derivatives.

## Why it works

**CHECKED.** Pair the heat equation with $Z/\|Z\|_2$ on the sphere, using norm convexity and the first nonconstant eigenvalue three. Multiply by $\|Z\|_2^{p-1}$ and integrate out time. Hölder and convexity of the time norm give the displayed inequality. Use square-root regularization on a finite time interval across zeros. The homogeneous powers solve $3-\beta(\beta+2)=0$, giving $1,-3$.

Evaluate the mean identity at the four coordinate vectors and differentiate with directions fixed. Trace reversal is its own inverse in dimension four. Thus $T=s^{-2}A$ with constant $A$ has trace-reversed divergence $-2s^{-3}(A-I\operatorname{tr}A/2)n$ and cannot be divergence free unless $A=0$.

## Limits

**CHECKED.** Constant tensors survive and need outer boundary data. Subtracting an average in rotating frames does not commute with the flat heat operator. Quotient annuli are handled on the cover.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), diagnostic only.** Test a trace-reversed stress observable away from insertion contacts. The calculation eliminates only the indicated monopole. Maxwell stress also obeys conservation, so this cancellation by itself cannot distinguish a mass gap.
