---
name: Bounding rational frequency rank by the dimension of ODE data
does: Exclude low-order autonomous algebraic differential equations even for dense frequencies with no differentiable phase parametrization.
use_when: An almost-periodic series has an exponential moment but arbitrarily small frequency spacings.
kind: rigidity
field: Complex analysis
status: proved
checked: Codex checked twist convergence, recovery by means and the real dimension factor.
source: https://hexagonmath.org/2612.06783v4 §5 Bohr–Kronecker–Picard–Brouwer theorem
found: 2026-12-26
---

## Statement

PROVED. Let $Y(t)=\sum a_j e^{-\lambda_j t}$ with distinct real $\lambda_j$, nonzero complex $a_j$ and $\sum|a_j|e^{\delta|\lambda_j|}<\infty$ for some $\delta>0$. If a nonzero polynomial in $Y,\ldots,Y^{(n)}$ over $\mathbb C$ vanishes identically on $|\operatorname{Re}t|<\delta$, then $\dim_\mathbb Q\operatorname{span}\{\lambda_j\}\le2n$. Rotation gives the corresponding single-line version.

## Why it works

Choose a relation of least order $m$, then least degree in its highest variable. Its highest partial cannot vanish identically. At a regular imaginary point solve locally for $Y^{(m)}$. Give $r$ independent frequencies free phases by extending them to a rational basis and exponentiating a rational-linear functional. Kronecker approximation on finite sets and diagonal extraction realize each twist as a limit of imaginary translates. Hence all twists satisfy the same autonomous equation.
CHECKED. On a narrower strip the exponential moment dominates every jet, so initial data vary continuously even if the rational coordinates grow. In a small phase cube uniqueness for the explicit ODE makes the first $m$ complex data determine the twisted function. Averaging against each opposite frequency on the imaginary axis recovers its twisted coefficient by dominated convergence. Thus a real $r$-cube injects continuously into $\mathbb R^{2m}$. Invariance of domain excludes $r>2m$. For $m=0$ analyticity forces a constant.

## Limits

CITED Kronecker, local analytic uniqueness and invariance of domain. Nonautonomous equations need a separate reduction. The construction supplies continuity, not differentiability, in the phase parameters.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no gap use seen. Translating an absolutely convergent heat trace inside its half-plane can give a frequency test, but the dimension count cannot distinguish a soft first mode from a hard one.
