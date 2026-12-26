---
name: Radial transport before normalizing the residual
does: Propagate an inner squared error to a larger ball without turning a squared coefficient error into a first power.
use_when: A bounded residual nearly solves a radial transport equation and the radial vector field is accurate only in mean square.
kind: bound
field: Metric geometry and elliptic estimates
status: proved
checked: CHECKED by Codex by recovering the sign of the multiplier and the two quadratic error estimates.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Bi-Lipschitz-Coordinates-at-Regular-Points-of-Noncollapsed-RCD-Spaces-September-25-2026/paper.pdf §4.4, radial transport (pinching.tex)
found: 2026-12-22
---

## Statement

PROVED, sufficient analytic form of the lemma. In a ball $B_{4R}(z)$, $R>1$, on a smooth $n$-manifold or the source's noncollapsed $\mathrm{RCD}(K,n)$ space, use volume $m$, $t=d(z,\cdot)$ and a locally Lipschitz $f$ with weak $\Delta f=a$ constant in $[n,n+1]$. Let $w$ be bounded Sobolev, $\|w\|_\infty\le M$, $\alpha=\|w\|_{L^2(B_R)}$. Assume on $B_{3R}$ that
$$
 \|\langle\nabla t,\nabla f\rangle-t\|_2\le s,\qquad
 \|\langle\nabla f,\nabla w\rangle-w\|_2\le M(\alpha+s).
$$
Then $\int_{B_{2R}}w^2\,dm\le C(n,R,M)(\alpha^2+s^2)$. In the paper the second error includes a small affine function of the coordinates.

## Why it works

Write $\operatorname{div}(w^2\nabla f)=(a+2)w^2+2w e$ with $e=\langle\nabla f,\nabla w\rangle-w$. Test against $\phi=e^{-A(t-R)_+}\min(1,(3R-t)_+/R)$, $A=2(n+4)/(R-1)$. CHECKED. On the annulus $R<t<3R$, $(t-1)|\phi'|\ge(a+3)\phi$. Thus the left side after rearrangement controls $J=\int_{\rm annulus}(|\phi'|+\phi)w^2$. Keep one $w$ in this norm and bound only the other by $M$. The radial coefficient error costs at most $M\|\phi'\|_\infty^{1/2}s\sqrt J$. The source costs at most $2M(\alpha+\sqrt J)(\alpha+s)$. Absorb the square roots and use $\phi\ge e^{-AR}$ up to $2R$.

## Limits

Normalizing by $\alpha$ first can destroy the sup bound. The multiplier loses a factor $e^{AR}$, so the statement is for a fixed rescaled radius. I did not verify the construction of the Poisson replacements and affine approximation supplying the assumptions.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, no direct use. Distance from a flat link configuration would require a uniformly accurate radial generator through cut loci and stabilizers. The displayed constant already grows exponentially with the dimension of a product of link groups.
