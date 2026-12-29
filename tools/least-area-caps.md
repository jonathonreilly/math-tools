---
name: Least-area caps with residual attenuation
does: Produce many affine exponential filters whose squared Fourier outputs have positive mean and small variance.
use_when: Frequencies are vertices of one polygon and no vertex carries enough mass by itself.
kind: concentration
field: Fourier analysis
status: proved
checked: CHECKED by Codex on cap dilation, mass depletion and the Gram square sum.
source: https://github.com/long-mathematics/schrodinger-observability/blob/d218d65931150c960519dd1bea356ef6f2c433de/papers/convex-spectra.pdf §§1–2, Lemmas 2–4 and proof of Theorem 1, pp. 2–3
found: 2026-12-28
---

## Statement

PROVED. On the probability two-torus let $u=\sum_{\xi\in\Lambda}c_\xi e^{2\pi i\xi\cdot x}$ with $\Lambda\subset\mathbb Z^2$ finite in convex position (all vertices), $p_\xi=|c_\xi|^2$, $\sum p_\xi=1$, $\max p_\xi\le q/4$, $0<q<1/16$. There are $1/(256q)\le M\le e^2/q$ nonnegative-on-$\Lambda$ affine functions $L_i$. Put $g_i=e^{-L_i}$, $a_i=g_i\prod_{h<i}(1-g_h)$, and $Y=\sum_i|a_i(D)u|^2$ where $D$ indexes Fourier coefficients. Then $\int Y\ge e^{-2}/256$ and $\operatorname{Var} Y\le128q$.

## Why it works

While $\mu=p\prod_{h<i}(1-g_h)^2$ has total at least $1/2$, take a consecutive block of mass at least $q$ with least hull area $a$. It has at least four vertices and is proper. Give its chord height one and its minimum height zero. Contracting toward a minimum shows that the cap of height $s\ge1$ has area at most $s^2a$. Cut its vertices into successive minimal mass-$q$ blocks. Disjoint interiors and the atom bound give mass at most $q(1+5s^2/4)$. Thus $\sum\mu g_i^2\ge e^{-2}q$ and by summing unit layers $\sum\mu g_i\le64q$.
 
CHECKED depletion is between $e^{-2}q$ and $128q$. Each Gram entry $K_{ij}=\sum p a_i a_j$ is at most $64q$ by using the earlier residual, and $\sum K_{ij}\le1$ by telescoping. Every nonzero difference occurs at most twice since three parallel sections of equal length would violate extremality at the middle section. Parseval off zero and Cauchy–Schwarz give variance at most $2\sum K_{ij}^2$.

## Limits

Expanding the products back into single affine translations costs up to $2^{M-1}$ terms. The resulting observation bound is weaker than the CITED Nazarov route. I did not verify the full arbitrary-lattice extension.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED no direct application. Repeated gaps or large multiplicities defeat the difference count before any spectral damping estimate.
- Planar thick-set observation (2026-12-28) — ARGUED the continuum version needs an overlap measure replacing discrete multiplicity, particularly near zero differences.
