---
name: Survival via a depleted product state
does: Turn a low-capacity profile into a lower bound on survival of a killed exclusion process.
use_when: A positive semigroup is tested in equilibrium and avoidance can be imposed by rotating local amplitudes.
kind: decay-and-gaps
field: Interacting particle systems
status: proved
checked: Codex rederived the leading constant using an unoptimized logarithmic profile. Large deviations not replayed.
source: https://arxiv.org/pdf/2612.35630v1 pp. 8–9 (21)–(34), S1 pp. 10–11
found: 2026-12-26
---

## Statement

PROVED. On a finite undirected graph let bonds exchange bits at rate one, start from iid fair bits and kill at rate $\lambda\ge0$ when vertex $o$ is occupied. Write $P(t)$ for survival at $t\ge0$. For $0\le\phi_x\le\pi/4$ and $\phi_o=\pi/4$,
$$-\log P(t)\le\sum_x\log(1+\sin 2\phi_x)+t\sum_{xy\in E}\sin^2(\phi_x-\phi_y).$$
Count each bond once. On the square lattice, infinite volume first, this gives $\limsup_{t\to\infty}(-\log P(t))\log(t)/t\le\pi^3/4$. The matching direction for fixed positive killing invokes a CITED occupation-time large deviation bound.

## Why it works

PROVED. For the negative killed generator $H$ and normalized constant vector $u$, $P=\langle u,e^{-tH}u\rangle$. For a nonnegative unit vector $f$, pay $2\log\max(f/u)$ to substitute $f$ on both sides by entrywise positivity. Spectral Jensen then costs $t\langle f,Hf\rangle$. Take site amplitudes $(\cos,\sin)(\pi/4-\phi_x)$. The worst ratio occurs at all empty. A swap has expectation $\cos^2(\phi_x-\phi_y)$.

CHECKED independently. Average over unit cells a radial function equal to $\pi/4$ up to radius 1, then $(\pi/4)\log(R/r)/\log R$ out to $R=\sqrt t/\log t$, then zero. The first cost is $O(R^2)$. Integrate directional derivatives along unit segments and use Cauchy–Schwarz before summing cells. The bond sum is at most the continuum energy $2\pi(\pi/4)^2/\log R$. This recovers the constant without solving the free-boundary equation.

## Limits

ARGUED. Positivity as a quadratic form alone cannot justify vector substitution. The constant is for survival. Squaring it to bound coherence doubles the exponent. The two-dimensional cost uses recurrence.

## Tried on

- Yang–Mills mass gap (2026-12-26). ARGUED, open as an obstruction test. Look for a gauge-invariant transverse profile around a proposed extended defect with sublinear cost and overlap with a centered observable. Kill if the centering destroys entrywise domination or if a longitudinal volume factor survives. A four-dimensional point has no such vanishing capacity at fixed lattice core. No Wilson lower gap bound follows.
