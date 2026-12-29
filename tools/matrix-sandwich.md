---
name: Matrix circuits as simultaneous two-sided compressions
does: Encodes a noncommutative system by binary matrix slices and scalar targets without changing solution size.
use_when: The left and right maps must implement a whole ordered calculation at once.
kind: algebraic
field: Tensor complexity
status: proved
checked: CHECKED by Codex — all gate signs and order by hand
source: https://hexagonmath.org/2612.09706v1 §3 Normalized core
found: 2026-12-28
---

## Statement

PROVED. For a fixed finite noncommutative arithmetic circuit with equality constraints and central scalar parameters over a commutative unital ring, name every wire, reserving index zero. There is a solution in $d$-square matrices iff a common block row $P$ and block column $Q$ with $P_0=Q_0=I_d$ satisfy $P(M\otimes I_d)Q=N I_d$ for the following slices. Use matrix units $E_{ij}$ at wire indices. Except as indicated $N=0$.
- Tie each wire $X$ with $E_{X0}+E_{0X}$. For the unit use $E_{X0}$ with $N=1$.
- For $X=Y$ use $E_{X0}+E_{0Y}$. For $Z=XY$ use $E_{Z0}+E_{XY}$.
- For $Z=X+Y$ use $E_{X0}+E_{Y0}+E_{0Z}$. For $Z=X-Y$ use $E_{X0}+E_{0Y}+E_{0Z}$.
- For $X=aI$ use $E_{0X}+a E_{00}$ or use $E_{X0}$ with $N=a$.

Copy wires by equality to avoid repeated positions in a slice. Use subtraction for zero and addition for integer constants.

## Why it works

CHECKED. A matrix unit reads $P_iQ_j$. The ties force $Q_X=-P_X$, so multiplication reads $P_Z-P_XP_Y$ in the specified order. Each other slice is the displayed linear difference. Conversely every solution supplies both families of blocks.

## Limits

This is the normalized simultaneous problem only. The full paper uses extra rank markers to force this normalization and label matching under unrestricted transformations. Those steps have not been verified here.

## Tried on

- Yang–Mills (2026-12-28). ARGUED — No direct use. Polynomial identities on a truncation do not certify a uniform inequality on the continuum field algebra.
