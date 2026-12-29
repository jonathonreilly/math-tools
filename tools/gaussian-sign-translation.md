---
name: Translating Gaussian sign cells by a farthest vertex
does: Normalize a sum of absolute projections against a minimum over subset flips, for arbitrary correlations.
use_when: A union bound loses strip overlap and the index realizing a Gaussian minimum is random.
kind: comparison
field: Gaussian convex geometry
status: proved
checked: CHECKED (Codex) by the bijection off ties, the derivative under the integral and the parallel and orthogonal test cases.
source: https://github.com/enpchad/kunisky-gaussian-minima/blob/777b7dbf09ed69da8bfd48e1effa0cb90dae0441/Paper.pdf p. 9, §4.1, Lemma 4 and p. 10, eq. (13)
found: 2026-12-28
---

## Statement

PROVED. For a finite nonempty list of real unit vectors $u_i$ in $\mathbb R^d$, let $G$ be standard Gaussian, $X_i=u_i\cdot G$, $\sigma_i=\operatorname{sgn}X_i$, $h=\sum |X_i|$, $m=\min |X_i|$ and
$$T=\min_{\varnothing\ne J}\frac{\sum_{i\in J}|X_i|}{\|\sum_{i\in J}\sigma_i u_i\|^2},$$
omitting zero denominators. Then $T\le m$ and $E[hT]=1$, even for repeated lines. In particular $E[m^2]\ge1/E[h^2]$.

## Why it works

CHECKED. For $z>0$ maximize $\|y+zv_\epsilon\|^2$ where $v_\epsilon=\sum\epsilon_i u_i$ over all signs. With $g=y+zv_\epsilon$, flipping $J$ gives precisely $g\cdot w_J\ge z\|w_J\|^2$, $w_J=\sum_J\epsilon_i u_i$. Singletons force the signs at $g$. Ties of distinct vertices occur on hyperplanes and equal vertices cannot give distinct maximizing signs. The translated cells thus partition $\{T\ge z\}$ almost everywhere with Jacobian one.

With $\gamma$ the Gaussian density, $I(z)=\int\min_\epsilon\gamma(y+zv_\epsilon)\,dy=\Pr(T\ge z)$. The negative derivative is $E[h\mathbf1_{T\ge z}]$ by the maximizing branch and an integrable Gaussian envelope on compact $z$-intervals. Integrate from zero to infinity. Cauchy–Schwarz gives the consequence. For identical lines $T=|X_1|/n$ and for orthonormal lines $T=m$, checking two extreme geometries.

## Limits

ARGUED. Computing $T$ can require exponentially many subsets. Replacing it by $m$ loses an explicit nonnegative slack $E[h(m-T)]$. The paper keeps that slack in a conditional affine projection. I did not verify its long rational inequalities or sharp global theorem.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED use Gaussian probes on a finite list of normalized transfer rows only as a diagnostic. Duplicating every row leaves the empirical density matrix unchanged while rescaling $h,T$ inversely. The identity alone cannot force purity.
- Gaussian strip survival comparison (2026-12-28) — ARGUED compare the translation set to true simultaneous survival. Coincident normals already separate the events.
