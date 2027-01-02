---
name: Bounding missing boundary by visible rays
does: Turn a deficit of lines entering through a contact set into an area bound for the uncovered convex hull boundary.
use_when: A nonconvex set has large volume and most lines hitting it enter its hull at points of the set.
kind: bound
field: Integral geometry
status: proved
checked: Codex integrated a slab bound and recomputed the normalization.
source: https://arxiv.org/pdf/2612.37526v1 §§2, 6, pp. 6, 10–12, Lemma 6.5 and equation (9)
found: 2026-12-31
---

## Statement

PROVED in the selected-set setting of Lemma 6.5. CHECKED the following version uses only the geometric assumptions below. Let $K\subset\mathbb R^n$ be compact of positive volume, $n\ge2$, $D=\mathrm{conv}(K)$, $L=\mathrm{diam}(D)$, $\omega_j$ unit ball volume in dimension $j$. Scale so the spherical **mean** of the $(n-1)$-volumes of the orthogonal projections of $K$ equals $\omega_{n-1}$. Set $V=|K|/\omega_n$, $a=\mathcal H^{n-1}(K\cap\partial D)/(n\omega_n)$. Then
$$\frac{\mathcal H^{n-1}(\partial D\setminus K)}{n\omega_n}
\le \frac{n\omega_{n-1}L^{n+1}}{(n+1)\omega_n V^2}(1-a).$$

## Why it works

CHECKED. At a regular missing boundary point $y$ with outward normal $\nu$, set $s=(y-x)\cdot\nu$. For $u\cdot\nu>0$, slab fibers have length at most $t/(u\cdot\nu)$. Integrating projection areas over that hemisphere gives $|\{x\in K:s\le t\}|\le n\omega_n t/2$. Integrating the complementary linear lower bound to its zero yields $\int_K s\,dx\ge |K|^2/(n\omega_n)$. Polar coordinates at $y$ bound the same integral above by $b(y)L^{n+1}/(n+1)$, where $b$ integrates $|u\cdot\nu|$ over inward directions hitting $K$ with ordinary spherical area.

By the projection area formula, $\int_{\partial D\setminus K} b\,dS=n\omega_n\omega_{n-1}(1-a)$. Indeed every inward line from a contact already meets $K$, contributing $\omega_{n-1}$ per unit contact area. Combining gives the result.

## Limits

Long thin hulls pay $L^{n+1}$. This controls missing boundary, and still needs a diameter estimate and a large contact set. I did not verify the entire curvature argument or affine stability theorem.

## Tried on

- Yang–Mills (2026-12-31). ARGUED, no direct use. No Euclidean convex hull with a dimension-independent visibility constant is given by Wilson loop data.
- Newton's minimal resistance problem (2026-12-31). ARGUED, open transfer for inelastic variants. Test whether the incident direction law controls the cosine-weighted visible directions. A single beam generally fails that test.
