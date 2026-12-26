---
name: Dominated complex phase Hessian near a critical point
does: Construct a complex symmetric Hessian annihilating a characteristic vector with a quantitative real-part gap.
use_when: A localized complex wave phase must lie under a real envelope even where the real gradient vanishes.
kind: algebraic
field: Geometric optics
status: proved
checked: Codex checked both columns, the small-gradient Schur bound and necessity of the scalar test.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Power-law-violations-of-Yaus-nodal-upper-bound-September-23-2026/paper.pdf §4, dominated characteristic Hessian and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Smooth-counterexamples-to-Yaus-nodal-upper-bound-in-dimensions-three-and-four-September-23-2026/paper.pdf §3, admissible phase Hessians
found: 2026-12-22
---

## Statement

**PROVED** in the power-law manuscript. Let $\delta=10^{-6}$, $k$ sufficiently large, $e,v$ orthonormal in $\mathbb R^4$, $0\le b<1$ and $H$ symmetric real with $\|H\|\le k^{4\delta}$ and $J=b^2H(e,e)+H(v,v)\ge k^{-2\delta}$. There is a complex symmetric $S=U+iD$ with
\[
 S(be+iv)=0,\qquad H-U\succeq k^{-3\delta}I,\qquad \|S\|\le k^{20\delta}.
\]
For gradient $p=|p|e$, $b=|p|/\sqrt{1+|p|^2}$, this is the first derivative constraint for the eikonal equation in normal coordinates with phase gradient $p+i\sqrt{1+|p|^2}v$.

## Why it works

**CHECKED.** For $b>0$ the columns must obey $Dv=bUe$, $De=-Uv/b$. Their symmetry requires $b^2U(e,e)+U(v,v)=0$. Thus a strict gap requires $J>0$. For $b\ge k^{-12\delta}$ use $U=H-JI/(1+b^2)$, fill these columns by symmetry and take the remaining perpendicular block zero. The norm loss is at most $O(k^{16\delta})$.

For smaller $b$ put $K=k^{14\delta}$,
\[
 U=-K(I-vv^t)+b^2Kvv^t,\qquad D=-bK(ev^t+ve^t).
\]
Both equations hold directly, including at zero. In $H-U-k^{-3\delta}I$ the block on $v^\perp$ dominates $KI/2$. Its Schur cost is $O(k^{-6\delta})$ while the scalar block is at least $k^{-2\delta}-k^{-20\delta}-k^{-10\delta}-k^{-3\delta}$. This proves strict domination.

## Limits

**CHECKED.** A favorable Hessian trace alone gives no guarantee for a specified direction. The lemma sets only the quadratic jet. A phase on a whole patch needs higher transport equations.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), no direct use.** A complex saddle construction would need a contour or phase equation compatible with the Wilson measure and uniform control of all other modes. No such reduction follows from the jet.
