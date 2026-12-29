---
name: Four-corner isolation without dividing by a solution
does: Remove all terms depending on only one of two coordinates even for distributional coefficients and nodal solutions.
use_when: An analytic product hides a finite-range interaction among arbitrary one-body or spectator terms.
kind: rigidity
field: Mathematical physics
status: proved
checked: CHECKED by Codex. Checked the distributional pullbacks and the open-set argument. Also derived a separate finite-link Wilson test.
source: https://hexagonmath.org/2612.09658v1 §2, reduction to one interaction, rectangle identity.
found: 2026-12-28
---

## Statement

PROVED in the pair-potential case. CHECKED general form. On a product of connected real analytic manifolds with variables $x,y,Z$, suppose $D,F$ are analytic, $U=A(x,Z)+B(y,Z)+V(x,y)$ with $A,B$ distributions and $V$ locally integrable. Suppose $DU=F$ distributionally. Let
$\Delta V=\sum_{i,j=0}^1(-1)^{i+j}V(x_i,y_j)$
on independent copies. If $\Delta V$ vanishes almost everywhere on a nonempty open set and has modulus bounded below by a positive number almost everywhere on another, then $D=F=0$.

## Why it works

CHECKED. Pull back by projections, always keeping the same $Z$. With subscripts indicating the four choices, multiply each equation by the three missing factors to obtain
\[
(\prod D_{ij})\Delta V=\sum(-1)^{i+j}F_{ij}\prod_{(k,l)\ne(i,j)}D_{kl}.
\]
The right side is analytic and first vanishes on an open set, then everywhere. The second patch forces the product to vanish on an open set. A nonzero analytic $D$ would make all four nonzero sets dense open, a contradiction.

PROVED example. On a flat torus take $V=(\beta(x)+\beta(y))W(x-y)/2$ for bounded $\beta\ge b>0$ and a continuous even real nonzero $W$ vanishing near $\pm v$. First take both $x_i$ near zero and both $y_j$ near $v$. Then take $(x_0,y_0,x_1,y_1)=(x,y,y+v,x+v)$ with $W(x-y)\ne0$. The surviving two terms have the same sign.

## Limits

CHECKED. No distribution is evaluated on a diagonal. Exponential decay of all finite-volume momentum tails would supply analyticity in the paper's stationary argument. I did not check the thermodynamic hierarchy. A nonzero analytic interaction on a connected group cannot have the required open zero patch for its nonzero rectangle.

## Tried on

- Yang–Mills (2026-12-28) — CHECKED for local cancellation, failed for a direct gap bound. Apply the four-point difference to the log of a two-link conditional density at a plaquette corner. It isolates that plaquette exactly. Antisymmetrize the two insertions to test noncommutativity. The resulting scalar response still requires a volume comparison at order $D^{-4}$. See [the finite-volume test](../coverage.md#finite-volume-test).
