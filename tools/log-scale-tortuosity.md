---
name: Logarithmic scale selection for disagreement paths
does: Upgrade a finite lower logarithmic average of rescaled influence to exponential decay.
use_when: A surface integral gives borderline inverse-radius influence and straight crossings can be tested in separated rectangles.
kind: multiscale
field: Planar statistical mechanics
status: proved
checked: CHECKED by Codex — checked the shifted-grid selection, branching exponent and final mass comparison.
source: https://hexagonmath.org/2612.05710v1 — §1 first theorem, §§3–4 integrated pressure and tortuosity
found: 2026-12-22
---

## Statement

PROVED. On $\mathbb Z^2$ take symmetric translation-invariant ferromagnetic Ising bonds of finite sup range $R\ge1$, no self-bonds, iid real fields plus $h$, $0<\beta<\infty$. In the sup ball of radius $n$ pin its outer $R$ layers to either sign. Let $m(n;h)$ be half the disorder-averaged difference of the two origin magnetizations. If
$$\liminf_{S\to\infty}S^{-1}\int_{\log(2R+2)}^S e^t m(\lfloor e^t\rfloor;h)\,dt<\infty,$$
then $m(n;h)\le Ce^{-cn}$ for $n\ge R$, $c>0$. The premise holds for almost every $h$.

## Why it works

Integrating the pressure difference derivative over $h$ costs twice the weight of bonds to changed pins for the half-difference. Divide by area, then use Fatou. CHECKED. Along averages bounded by $K$, shift a grid of step $\log\gamma$ uniformly, $\gamma=M+1/4$. A threshold above $16K$ leaves at most one eighth of levels bad for a suitable shift on long grids. At good levels a straight parent forces order $\sqrt\gamma$ separated rectangle tests of probability at most a fixed $\rho<1$. This beats polynomially many rounded choices per level.

First-hit subdivision gives at least $M$ children, and at least $M+1$ unless straight. If fewer than half the levels on every branch are straight, equal splitting gives at least $[M(M+1)]^{n/2}$ leaves in depth $n$. Since $M(M+1)>\gamma^2$ for $M\ge1$, crossing uses order $N^{1+\alpha}$ sites for some $\alpha>0$. Expected available mass is only $O(N\log N)$ by monotonicity on the last octave. Markov gives a small annular crossing probability, then the paper iterates a finite-size test.

## Limits

No uniform $c$ in field or temperature. I did not verify every tube packing or the second theorem on stability. A prescribed exceptional field can evade the argument.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED. Failed as a direct transfer. No ordered Wilson disagreement path is provided, and a four-dimensional surface budget $N^3$ overwhelms a path lower bound just above $N$. A new surface witness would be needed.
