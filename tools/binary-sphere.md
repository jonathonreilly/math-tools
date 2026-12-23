---
name: Random polynomial half-space test on the sphere
does: Recover squared density error from one averaged binary question with a controlled tail.
use_when: The outgoing letter has smooth analytic noise and the history must stay intact.
kind: comparison
field: Harmonic analysis
status: proved
checked: Dec 18 scan checked arcsine expansion and linear Gaussian projection
source: [2026-12-18 L402–437](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-18-astra63.md#L402-L437)
found: 2026-12-18
---

## Statement

On $S^3$ with uniform probability let $u_h=p_h-r_h$ be differences of probability densities indexed by a random history $h$, with $E\|u_h\|_2^2<\infty$. Take an orthonormal vector basis $\phi$ of restricted polynomials through degree $n$, dimension $D\le2\binom{n+3}3$, projection $\Pi$. For independent standard Gaussian $g$ set $a^2=E_{h,g}|\int_{g\cdot\phi\ge0}u_h|^2$. Then $4Da^2\le E\|u_h\|^2\le2\pi Da^2+E\|(1-\Pi)u_h\|^2$ in $L^2$.

## Why it works

Constant diagonal gives kernel $R=\phi\cdot\phi'/D$. Sign correlation is $2\arcsin R/\pi$. Higher odd powers are PSD and the nonlinear remainder costs at most $(\pi/2-1)/D$ by squared row integrals.

## Limits

For mixtures of bounded-parameter normalized exponentials and mixtures of normalized quotients $f_1f_2/f_3$ of these with a uniform positive floor, the tail is $Ce^{-cn}$. Expand the reciprocal geometrically to small linear order in $n$ and truncate the product. Without the floor this argument fails.

## Tried on

- Yang–Mills mass gap (2026-12-18): Open. Choose $n$ proportional to log cube side, paying cubic log dimension. Keep both predictors on the same event and all old letters. Summable errors and the initial thermal cube are still needed.
