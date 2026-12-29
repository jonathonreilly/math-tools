---
name: Uniform fiber counts by a fixed Morse perturbation
does: Convert absolute isolated-zero finiteness under differential closure into a uniform bound on regular fiber components.
use_when: Parameters are unbounded and the same geometric object admits continuously many representations.
kind: local-to-global
field: Real analytic geometry
status: proved
checked: CHECKED by Codex — the parameter induction, exceptional fibers and countable choice of tilt by hand
source: https://github.com/openai/math/blob/25d68c071b/preprints/uniform-bounds-for-planar-polynomial-limit-cycles-September-24-2026/uniform-bounds-for-planar-polynomial-limit-cycles-September-24-2026.pdf §11, Projection count, with §5 for the input
found: 2026-12-27
---

## Statement

PROVED. Let $F:U\subset\mathbb R^a_p\times\mathbb R^n_x\to\mathbb R^m$ be real analytic on an open set with finitely many positive analytic margins $g_j$. Include chart boundaries so any bounded convergent sequence in $U$ whose margins stay uniformly positive limits in $U$ with all data analytic there. Require $\operatorname{rank} F_x=m\le n$ at every zero.

Assume every fixed finite extension retaining the equations, graph ties and open restrictions has finitely many isolated real solutions when all remaining variables are unknowns. Allowed extensions iterate addition of real coordinates, fixed constants and parameter specializations, sums, products, independent derivatives, reciprocals on declared nonzero sets, and equations and strict margins built from these. Then $\{x:F(p,x)=0,\ (p,x)\in U\}$ has uniformly bounded component count in $p$. For $m=n$ this bounds cardinality.

## Why it works

PROVED. On each nonzero-minor chart add its determinant squared as a margin. Use the proper barrier $1+|p|^2+|x|^2+\sum g_j^{-2}$ plus a fixed linear tilt. In the square case free the last parameter $t$. Each curve at fixed remaining parameters $b$ has $dt\ne0$ on nonzero tangent vectors, so meets a given height at most once. Each component attains a tilted minimum. With $y=(t,x)$, count
$$F=0,\qquad \nabla_y\rho+\ell-F_y^\top\lambda=0$$
where $\rho$ is the untilted barrier. CITED. Sard and Fubini yield one $\ell$ for which almost every $b$ has only regular critical solutions. Indeed, the universal equations solve for $\ell$ after $F=0$, and projection to $(b,\ell)$ is between manifolds of equal dimension. Restrict to invertible Jacobian in $(y,\lambda)$ and induct on parameter count, including all new margins. At zero parameters use isolated-zero finiteness.

CHECKED. If a bad fiber had more than the bound, finitely many excess points persist on disjoint implicit graphs in a common neighborhood. This contradicts the generic bound. For $m<n$ this persistence need not hold for entire components. Choose countably many witness fibers of increasing counts, take one tilt Morse on all of them, and apply the square result to the regular multiplier system in $(x,\lambda)$.

## Limits

Qualitative for a fixed formula. The family $\sin x=0$, $0<x<p$, has no isolated total zeros and unbounded fiber sizes. Appending $p=x+1$ violates closure. I did not establish the paper's closure verification for all singular passages, the main burden in applying this theorem.

## Tried on

- Yang–Mills (2026-12-27) · ARGUED · No direct use. Fixed-volume critical equations might meet a finite-dimensional hypothesis, but the number of variables grows with the cutoff and the lemma controls neither weights nor a uniform gap.
- Hilbert's sixteenth problem, second part (2026-12-27) · PROVED in the manuscript as the counting step. The separate task is uniform control of the analytic passage systems. No independent verdict on that resolution.
