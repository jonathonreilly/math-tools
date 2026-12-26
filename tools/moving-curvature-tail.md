---
name: Critical tail above a moving reaction threshold
does: Propagate a small critical tail while simultaneously removing a curvature potential from a Sobolev inequality.
use_when: Total critical energy can be large but the excess over a bounded background is small.
kind: bound
field: Ricci flow
status: proved
checked: Codex derived the explicit absorption constants and checked the scale cancellation. The compactness theorem and classification were not independently verified.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-L2-Einstein-Gap-for-Nonnegatively-Curved-Four-Manifolds-October-5-2026/einstein-gap.pdf §4, high-curvature estimate and common lifespan, §§5–6 for its use
found: 2026-12-22
---

## Statement

**PROVED** in the Ricci-flow setting. **CHECKED** with the following sufficient constants. On a smooth family of closed four-manifolds over $[0,T]$ with nonincreasing volume element, let $u\ge0$ be continuous, smooth where positive, and satisfy $(\partial_t-\Delta)u\le C u^2$ there. Suppose at each time and for Lipschitz $f$,
\[
 \|f\|_4^2\le S\int (4|\nabla f|^2+(1+B u)f^2)
\]
with $S>0,B,C\ge0$. Choose $K_0>0$, $CK_0T<1$, $K(t)=K_0/(1-CK_0t)$, $w=(u-K)_+$ and $S'=2S\max(4,1+BK(T))$. Take $\eta>0$ with $SB\eta\le1/2$, $2C\eta S'\le1$. If $\|w(0)\|_2^2e^{(1+4CK(T))T}<\eta^2$, then throughout the interval
\[
 \|f\|_4^2\le S'\int(|\nabla f|^2+f^2),\qquad
 \|w(t)\|_2^2\le e^{(1+4CK(T))t}\|w(0)\|_2^2.
\]

## Why it works

**CHECKED.** Until the first exit, $\int wf^2\le\eta\|f\|_4^2$ absorbs the potential. Subtract $K'=CK^2$ before testing by $2w$. For $Y=\int w^2$,
\[
 Y'\le-2\int|\nabla w|^2+2C\int w^3+4CKY.
\]
The cubic term is at most $2C\eta S'(\int|\nabla w|^2+Y)$. Gronwall rules out exit. A fixed threshold would leave a source even when the tail is initially tiny.

**PROVED.** In the application $u=|\mathrm{Rm}|$, scalar curvature remains nonnegative and entropy gives the weighted inequality. At a first crossing $t\max u=A>2$, write $Q=A/t\ge4K(t)$. A derivative bound (CITED Shi estimate) gives $w\ge Q/2$ on a ball of radius $c/\sqrt Q$. Noncollapse gives volume at least $v c^4/Q^2$, contradicting $Y=o(1)$. The gap in diffeomorphism types additionally assumes the exact Einstein classification.

## Limits

**ARGUED.** These bounds apply on existing smooth intervals. Existence up to $T$ needs a continuation criterion and the extra ball estimates. Positive volume growth would require its own bound.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), open.** For a smoothed curvature field check the excess in physical $L^2$ at the earliest usable flow time. Reject if the threshold must diverge with the cutoff so that $1/(CK_0)$ collapses. No small tail under the Wilson law, or comparison of flowed and unflowed pressures, is supplied.
- **ARGUED · Four-dimensional Yang–Mills heat-flow bubbling (2026-12-22).** Test energy concentration after subtracting a bounded smooth background. The estimate cannot exclude a bubble already carrying critical tail mass.
