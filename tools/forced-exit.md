---
name: Finding forced zeros at convex ray exits
does: Locates boundary zeros from a tangent-cone restriction and a sign test, even at nonsmooth origins.
use_when: The origin lies on a convex body's boundary and the field is constrained only there and on the rest of the boundary.
kind: local-to-global
field: Topological degree and convex geometry
status: proved
checked: CHECKED by Codex the exit continuity, transverse sign test and construction of a direction.
source: https://arxiv.org/pdf/2612.41146v1 §8.2 Theorem 8.10(a), pp. 30–32, compare Theorem B p. 4
found: 2026-12-26
---

## Statement

**PROVED.** Let $C\subset\mathbb R^n$ be compact convex with nonempty interior and $0\in\partial C$. Write $T=\overline{\mathbb R_{\ge0}C}$, $N=\{\nu:\langle\nu,y\rangle\le0\ \forall y\in T\}$. If $f:C\to\mathbb R^n$ is continuous, $f(x)\in T$ and $\langle x,f(x)\rangle\le0$ for every $x\in\partial C$, then the set
$$\partial C\cap\operatorname{int}T\cap(-N)$$
is nonempty and every point of it is a zero.

## Why it works

**CHECKED.** Among convex combinations of unit normals in $N$, choose $m$ of smallest norm. An interior ball centered at $q$ separates these combinations from zero by testing against $-q$. Minimality gives $\langle m,\nu\rangle\ge\|m\|^2$ for all unit normals. Hence $-m\in -N$ has a ball in $T$ and its ray exits $C$ at a desired point.

For any such exit $x$, some $q=sx$ with $0<s<1$ lies in the interior (the interior of a full convex cone is unchanged by closure, and interior rays through the body meet its interior). For small $w\perp x$ take the last point $x_w=\sigma(w)x+w$ of $C$ on that parallel ray. Compactness bounds the limiting coefficient above by one, and $(1-\eta)x+\eta(q+w/\eta)$ bounds it below by $1-\eta+\eta s$ for each fixed small $\eta>0$. Thus $x_w\to x$. Since $x\in-N$, $\langle x,f(x_w)\rangle\ge0$, giving $\langle w,f(x_w)\rangle\le0$. Approach along both transverse signs. All transverse components vanish and the two radial signs force zero.

## Limits

If only the sign holds, a constant nonzero vector in $N$ is a counterexample. The location statement requires a full-dimensional body. The infinite-dimensional extensions were not checked.

## Tried on

- ARGUED · Yang–Mills (2026-12-26) — No direct gap use. A zero of a finite-dimensional renormalization vector field need not imply contraction, and a box of effective couplings would first have to satisfy both boundary tests.
