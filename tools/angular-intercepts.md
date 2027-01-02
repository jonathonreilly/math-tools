---
name: Angular sampling of dual intercepts
does: Compress a maximum of minimum profile sums to at most ⌈π/(2√ε)⌉ representatives.
use_when: A path must cross a common interval and distances along it have strongly convex squares.
kind: comparison
field: Metric geometry
status: proved
checked: Codex rederived the cosine bound and cancellation, including boundary minima.
source: https://arxiv.org/pdf/2612.36081v1 pp. 8–9, 13–15, Lemmas 7–8 and 12–13
found: 2026-12-28
---

## Statement

PROVED for distances across the separator in a simple polygon. CHECKED in the following functional form. On $[0,L]$, $L>0$, take a finite nonempty family of nonnegative convex 1-Lipschitz functions $F_i$ and a query $G$ of the same kind. For each such function $F$, require $F(t)^2-t^2$ convex. Put
$$b_F(s)=\min_t(F(t)-st),\qquad d_i(G)=\min_t(F_i(t)+G(t)).$$
For $0<\epsilon<1$, split $[0,\pi]$ into $N=\lceil\pi/(2\sqrt\epsilon)\rceil$ equal pieces. For each midpoint $\phi$, keep one maximizer of $b_{F_i}(-\cos\phi)$. For every admissible $G$ the maximum of $d_i(G)$ on the retained indices is at least $(1-\epsilon/2)\max_i d_i(G)$.

## Why it works

CHECKED · At a minimizer $u$ for a winning pair choose opposite supports $s=-\cos\theta,-s$. Interior slope intervals intersect after reflection. At zero take $s=F'_+(0)$ since $F'_+(0)+G'_+(0)\ge0$, and reflect for $L$. With $a=F(u)$ and $h=t-u$, convexity of the corrected square gives $F(t)^2\ge a^2+2ash+h^2$ by one-sided differentiation, even for $a=0$. Project $(a\cos\theta-h,a\sin\theta)$ on $(\cos\phi,\sin\phi)$. Thus $b_F(s')+s'u\ge a\cos(\theta-\phi)$ for $s'=-\cos\phi$. Reflect both angles for $G$, then add. Substitution of the retained maximizer only increases the sum of intercepts, a lower bound for the new minimum. The nearest midpoint misses by at most $\sqrt\epsilon$.

## Limits

The square hypothesis supplies the quadratic gain. A single affine positive profile violates that hypothesis on a nontrivial interval. The full polygon argument adds both diameter endpoints and two lists, and uses extra same-side geometry (CITED in Lemma 9). I did not audit that geometric reduction.

## Tried on

- ARGUED · Yang–Mills (2026-12-28) — No direct use seen. A pressure integral does not have this max–min form. Even a proposed path surrogate would need the corrected-square test along a single compact holonomy circle.
