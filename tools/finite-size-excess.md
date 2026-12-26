---
name: Exchanging the finite-size excess
does: Bounds the cost of doubling a width by the excited trace in the original rectangle.
use_when: The leading eigenvalue varies with width and the same partition function can be read in both directions.
kind: comparison
field: Lattice statistical mechanics
status: proved
checked: Codex checked the exchange and the extra factor one half algebraically. No Lean run.
source: https://github.com/richardsondx/yang-mills-one-box/blob/04f6fce9c833651acf2d68b0580b257b439f9780/ONE-BOX.md §§1–3 and THRESHOLD.md §1
found: 2026-12-25
---

## Statement

PROVED (Richardson). For positive integers $a,t$, let $Z(a,t)=Z(t,a)=\operatorname{Tr}T_a^t$ with each $T_a$ nonzero, positive semidefinite, self-adjoint and trace class. Spectra count multiplicities. Put $g(a)=\log\|T_a\|$ and $X(a;t)=\log Z(a,t)-tg(a)$. There is a nonnegative nonincreasing function $C(a)=g(a)-a\lim_b g(b)/b$ with
\[
 X(b;a)-X(a;b)=bC(a)-aC(b),\quad Y=X(4a;a)\le 4X(2a;a)=4X.
\]
CHECKED (refinement). $Y\le 2X+\tfrac12\log(1+(e^{4X}-1)^2)$.

## Why it works

CHECKED. Log convexity of the power sum and symmetry make $g$ convex by taking the limit in $t$. Its slope at infinity is finite by $ag(b)\le\log Z(a,b)$. Hence $C(a)=\lim_b X(b;a)/b$, giving both signs. Since $X$ decreases with time, $X\ge X(a;2a)+aC(a)$ and $Y\le X(a;2a)+4aC(a)$. Subtract twice the first exact exchange from the second. The difference $Y-2X$ equals
\[
 X(a;4a)-2X(a;2a)+[X(4a;2a)-X(2a;4a)]/2 .
\]
Retain only the positive term. Square the excited weights separately and bound their sum of squares by the square of their sum.

## Limits

CHECKED. Fix all other widths throughout each exchange. This does not estimate the first $X$. Even a single extra top state costs $\log 2$. The coefficient $1/2$ here is a hand refinement of the published comparison.

## Tried on

- Yang–Mills (2026-12-25) — CHECKED, worked for propagation on isotropic periodic boxes. A bound valid on a free photon without further input cannot yield the required seed. Use full purity if the vacuum normalization is inaccessible.
