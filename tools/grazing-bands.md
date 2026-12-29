---
name: Short flights compensate a grazing singularity
does: Turn angular smallness of a source into a small transport bound despite a reciprocal normal velocity.
use_when: A characteristic integrates over a distance proportional to its angle with a surface and the source can be measured on cones.
kind: bound
field: Kinetic transport
status: proved
checked: Codex checked the band integral, cone exponents and why a discrete angular law needs its own estimate.
source: https://hexagonmath.org/2612.07595v1 §2.5, nearly tangential velocities
found: 2026-12-28
---

## Statement

PROVED — Scalar version. Let $G_t$ be a measurable family of positive velocity measures. Write $q=|u_1|/|u|$ for $u\ne0$. Assume for $0<\lambda\le1$ and a.e. $t$ that $\int_{0<q\le\lambda}|u|^{p-1}dG_t\le C\lambda^\gamma M(t)$ with $\gamma>0$, $M\ge0$ bounded. For attenuation bounded by $e^{-c|t-y|/q}$, $c>0$, the contribution at $0<q\le\theta\le1$ is bounded by
$$\int_{\mathbb R}\int_{0<q\le\theta}
\frac{|u|^p}{|u_1|}e^{-c|t-y|/q}\,dG_t\,dt
\le\frac{4 C\theta^\gamma}{c(1-2^{-\gamma})}\|M\|_\infty.$$
Zero normal velocities require separate treatment.

## Why it works

CHECKED — On $\lambda/2<q\le\lambda$ use $1/q\le2/\lambda$, then integrate $e^{-c|t-y|/\lambda}$ to obtain $2\lambda/c$. Sum at $\lambda=\theta2^{-j}$. A single bound by the largest cone before integrating would lose the cancellation.

PROVED — For a hard-sphere pair with maximum speed $D$, the output law has speed at most $\sqrt2 D$ and mass $O(d)$ in $|u_1|\le d$. Hence for $p=2,4$ the weighted cone mass is $O(\lambda D^p)$. For $p=0$ the exact law is $2a$ times the uniform probability on a sphere of radius $a$ about the pair mean $V$ in three dimensions. When $|V|\ge2a>0$, divide the axial band estimate by $|V|/2$. Otherwise, above speed $\sqrt\lambda a$ use axial width $3\lambda a$ and divide by $\sqrt\lambda a$. Below that speed, a ball of radius $h$ takes at most $O(h^2/a^2)$ of the probability by cap area. Dyadic shells weighted by $2a/|u|$ sum to $O(\sqrt\lambda)$. Zero radius has zero rate.

## Limits

A single atom of fixed mass at unit speed with $q\to0$ already precludes a uniform positive cone exponent. The cap argument cannot be transferred to arbitrary collision grids. Spatial attenuation must hold along the full flight. I did not verify the constructed discrete collision laws.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. No direct use. A scale decomposition would first need a parameter governing both the reciprocal loss and attenuation length. A formal angular count without that length fails the test.
