---
name: Tilting a thin cell at fixed mass
does: Force macroscopic changes of map value while moving just one small atom a short distance.
use_when: A proposed continuity exponent for an optimal assignment ignores changes of the winning index.
kind: counterexample
field: Optimal transport
status: proved
checked: Codex integrated the reassigned mass and checked optimal costs by coordinate projection.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Sharp-One-Third-Stability-of-Brenier-Maps-September-25-2026/article.pdf §2 and end of §5
found: 2026-12-26
---

## Statement

**PROVED** On the uniform probability cube \([-1,1]^d,\ d\ge2\), let \(0<a<1/2,\ b=a/2\). Take gradients of
\[
 u=\max(|x_1|,a),\qquad v=\max(|x_1|,a+bx_2).
\]
These are the quadratic optimal maps to their own laws \(\mu,\nu\). Both laws put \((1-a)/2\) at each of \(\pm e_1\). Mass \(a\) goes respectively to \(0,be_2\). Then
\[
 W_1=ab,\quad W_2^2=ab^2,\quad
 \|\nabla u-\nabla v\|_2^2=b/2+ab^2 .
\]
No uniform exponent above \(1/3\) for \(W_2\) or \(1/4\) for \(W_1\) is possible here.

## Why it works

**CHECKED** On slice \(x_2=t\) the middle interval changes probability by \(bt\). Its signed average vanishes, but the average absolute change is \(b/2\). Orthogonal components of the gradient cost precisely that switch and the new middle slope squared times its mass. Projection onto coordinate two gives the matching lower costs. Optimality follows from the supporting plane inequality, with equality at the maximizing slope.

## Limits

There are only three sites and their mutual separation stays positive within either target. The vanishing central mass is essential to this test. It says nothing against an estimate with lower mass bounds.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26), failed for a general stability shortcut. If a blocking argument assumes that close laws give square-root control in \(W_2\) of their canonical optimal couplings to a common reference, this family kills that step. It gives no obstruction for smooth Wilson-specific maps.
