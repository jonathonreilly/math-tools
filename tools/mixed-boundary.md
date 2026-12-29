---
name: Crossing a mixed boundary by shrinking tangent discs
does: Extend a holomorphic map with complementary tangencies from a convex domain across a mixed boundary point.
use_when: The transverse speed is controlled by tangential speed and local product charts separate the map.
kind: local-to-global
field: Complex geometry
status: proved
checked: Codex checked the Stokes sign, the two scale ratios and the exclusion of exceptional curves.
source: https://github.com/openai/math/blob/25d68c071b/preprints/Universal-cover-splitting-for-compact-Kahler-manifolds-September-23-2026/paper.pdf §§3–5, Hartogs and mixed-boundary propositions
found: 2026-12-26
---

## Statement

**PROVED.** Let $X$ be compact connected Kähler with a holomorphic splitting $T_X=E_1\oplus E_2$ into integrable subbundles of positive rank. For a convex domain $B\subset\mathbb C^2$ a holomorphic map $f:B\to X$ with $f_s\in E_1,\ f_t\in E_2$ extends with the same properties across any boundary point with a $C^2$ defining function of nonzero differential whose complex tangent has both coordinate components nonzero. No immersion or orthogonal splitting is needed. In particular, holomorphic unit discs tangent respectively to the two bundles with a common centre are the axes of a unique such map on the bidisc.

## Why it works

**CHECKED.** Write the source as $p+au+bv$ with $v$ tangent, $b_1b_2\ne0$ and positive real $u$ outward. For $u=x<0$ near zero, discs $|v|\le r(x)=k\sqrt{-x}$ lie inside for small $k$. With $P_i$ the projections, $f_u=\sum_i(a_i/b_i)P_i f_v$, so $|f_u|\le C|f_v|$. Stokes for the closed pulled-back Kähler form gives the area derivative
\[
 A'(x)\le\int_0^{2\pi}r(C+r')|f_v|^2\,d\theta\le0
\]
near zero. The shrinking boundary contributes the negative term. At $x=-\delta$ use disjoint annuli $\lambda/2<|v|<2\lambda$ with scales spaced by 5 between $\delta^{3/4}$ and $\delta^{5/8}$. There are unboundedly many, all inside, with $\delta/\lambda\to0$ and $\lambda/\sqrt\delta\to0$. One has area tending to zero.

**PROVED.** After rescaling, derivatives on its middle annulus tend uniformly to zero. Otherwise maximize distance-to-edge times derivative and rescale again to get bounded derivatives and central speed one, contradicting vanishing area in a target chart. In one product chart the slice has components $g_i(v)$. Use $g_i(v+(a_i/b_i)(u-x))$ on $\lambda<|v|<5\lambda/4$, $|u-x|<\eta\lambda$, $\eta\max(1,|a_i/b_i|)<1/8$. Local separation gives agreement on an open germ. The original thin core plus this shell is a Hartogs figure reaching past $p$.

**CITED + CHECKED.** Ivashkovich gives meromorphic filling. If a graph fibre contained a curve, a scalar component $h$ in one product factor would vary on it. For the first factor a general point is isolated in its $(s,h)$ level, since $s$ is nonconstant on each surface branch. In a small closed coordinate ball this level misses the boundary. Nearby ordinary levels still miss it, but have a free $t$ direction, giving compact positive-dimensional analytic sets in a ball. This is impossible. Exchange roles for the second factor. Properness and connectedness off the exceptional set give singleton fibres, then local removability. Exhaust the bidisc by $|s|^{2m}+|t|^{2m}<R^{2m}$ using the given axes for the unmixed boundary points.

## Limits

The speed comparison degenerates when $b_i=0$. A nonclosed Hermitian form adds an interior term to Stokes. I did not verify the general meromorphic extension theorem. This proof requires integrability, unlike [rational diagonal reconstruction](diagonal-box.md).

## Tried on

- Yang–Mills (2026-12-26) — **ARGUED, untested.** Test for a positive, uniformly bounded sum of shell errors between lattice and physical scales. With $N$ disjoint scales and total $C$, one scale costs at most $C/N$. Kill a proposed application if it needs every shell small or if only the signed sum is bounded. Selection alone is group blind.
