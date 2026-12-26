---
name: Charging a cross-bracket at the later start
does: Controls a spatially integrated martingale through a decreasing Green kernel despite different start and stop times.
use_when: Earlier active sites remain in a shrinking boundary layer and the covariance has a positive primitive.
kind: concentration
field: Planar probability and SLE
status: proved
checked: Codex checked the time ordering, Green derivative, occupation argument and slab exponents by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-explicit-exact-Hausdorff-gauge-for-SLE-September-26-2026/An-explicit-exact-Hausdorff-gauge-for-SLE-September-26-2026.pdf §4, boundary-layer occupation, asynchronous brackets and slab summation
found: 2026-12-22
---

## Statement

**PROVED** for the SLE application. **CHECKED** general calculation. Let $A$ have finite nonatomic measure $\mu$. For jointly measurable predictable integrands $b_t(z)$ against one Brownian motion assume stochastic Fubini is valid, and $b$ vanishes outside a single active interval $[\sigma_z,\tau_z)$ per point. On joint activity for almost every distinct pair assume
$|b_t(z)b_t(w)|\le M(-\partial_t K_t(z,w))$ with $K$ nonnegative, symmetric and absolutely continuous on the overlap, using its right limit at the start. Suppose at each finite start
\[
 \int_{\{\sigma_w\le\sigma_z<\tau_w\}}K_{\sigma_z}(z,w)\,d\mu(w)\le B
\]
for almost every starting $z$, pathwise. Then the spatial integral of these stochastic integrals has quadratic variation at most $2MB\mu(A)$, hence upper tail at $x>0$ at most $\exp[-x^2/(4MB\mu(A))]$ for positive denominator.

## Why it works

**CHECKED.** Expand the square of the spatial integral. Charge each overlapping pair to its later start, integrating the decrease only until the earlier finish. For each $z$ the time is now fixed before integrating over $w$. Ties can be counted twice. This avoids taking a pointwise time supremum of the kernel.

**PROVED** application. In a simply connected planar domain with connected unbounded complement, the Dirichlet Green kernel normalized by $K_{\mathbb H}(z,w)=\log|(z-\bar w)/(z-w)|$ integrates to at most $Cr^2$ over the layer of boundary distance at most $r$, uniformly in $z$. Brownian motion entering the layer has a universal chance to hit the complement in time $Ar^2$. A fixed scaled annular circuit forces intersection by connectedness. Restart a block on each next return after the previous block expires. The geometric expected block count and the **CITED** occupation formula give the bound.

For chordal SLE with $0<\kappa\le4$, $p=1-\kappa/8$, consider first approaches from $r$ to $qr$ for fixed $0<q\le1/(8e)$ in a unit disk with fixed free collar. The live Green weight is $R^{-p}\sin^{8/\kappa-1}\theta$ at full conformal radius $R$ and centered image angle $\theta$. Its active noise is bounded by $Cr^{-p}\operatorname{Im}Z/|Z|^2$ for centered image $Z$. The kernel decrease is four times the product of the two geometric factors in capacity time. Earlier active points are in the same layer. Thus a slab costs $Cr^{2-2p}$ in bracket. For $r_j\asymp\delta q^j$ spend $\delta^{-p}/(j+1)^2$ on increment $j$. Summing gives failure $Ce^{-c\delta^{-2}}$ through any prescribed finer mesh.

## Limits

An arbitrary family of stopping times does not supply the layer bound. For $\kappa>4$ the angular exponent drops below one. The paper switches methods. I did not reconstruct all finite Green changes of law in §3.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22) · open as a test.** Reveal physical blocks of a bridge and first ask whether the cross-bracket of two *centered* boundary observables can be paid by a common decreasing kernel with bounded row integral at the later start. Test the free longitudinal and transverse parts separately. If only an absolute free-field majorant survives, it gives no nonabelian gain.
