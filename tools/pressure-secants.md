---
name: Temperature secants for two box sizes
does: Turns an asymptotic pressure ratio into a width estimate without differentiating its error.
use_when: The leading energy per site cancels in a signed comparison of two volumes.
kind: bound
field: Statistical mechanics
status: proved
checked: Codex checked the uniform scale in the block estimate, then derived the secant and crossing bounds.
source: https://doi.org/10.5281/zenodo.25553273 Theorems 1–2 and Proposition 6, coverage/su2-lattice-2026-12-notes.md §10
found: 2027-01-01
---

## Statement

PROVED input. For a compact connected Lie group of dimension $\nu$, smooth central nonnegative deficit vanishing just at identity with positive Hessian there, dimension $d\ge2$, and periodic lengths at least $\beta^{1/(2d+3)}$, let $Z_V^-$ be the integral of $\exp(-\beta\sum d_p)$ over Haar links. For $\beta$ sufficiently large, uniformly for $t$ in a fixed compact subinterval of $(0,\infty)$,
\[
 V^{-1}\log(Z_V^-(t\beta)/Z_V^-(\beta))
 = -\tfrac12(d-1)\nu\log t + O(\beta^{-1/(2d+3)}\log\beta).
\]
CHECKED consequence for SU(2) half-trace Wilson in 4D. Let $V=8s^4$, spatial lengths $2s$, and $p=2\log Z_V^--\log Z_{2V}^-$ at time lengths $s,2s$. A passage from $1/100$ to $\log(7/6)$ of width $w$ ending at $b$ satisfies
$Vw\ge c b^{1+1/22}/\sqrt{\log b}$ for sufficiently large $b$, with absolute $c>0$.

## Why it works

The paper cuts into blocks of length $\lfloor\beta^{1/(2d+3)}\rfloor$. Logarithmic cost per boundary variable and the small nonlinear error in tree coordinates fit the displayed error. The Gaussian determinant cancels in the ratio.

By [wrapped-rectangle](wrapped-rectangle.md) one has $s>\sqrt b/4$, so the minimum-length condition holds on the top half of the coupling interval. Write $\eta=\beta^{-1/11}\log\beta$. At $t=1$ the derivative of the convex log integral lies between the slopes to $1\pm\sqrt\eta$, within $O(\sqrt\eta)$ of $-9/2$ per site in both boxes. Subtract, undo the factor $\beta$ from differentiating in $t$, and integrate over the passage to obtain the result. When $w>b/2$, $V\ge b^2/32$ suffices by itself.

## Limits

The constants are asymptotic. At fixed coupling the error does not tend to zero as volume grows. The pressure input includes U(1).

## Tried on

- Wilson rise (2027-01-01), CHECKED. This excludes width of order $1/V$ along divergent endpoint couplings, but allows widths whose sum over geometrically increasing sizes is finite.
