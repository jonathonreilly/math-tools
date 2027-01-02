---
name: Integral sections at a row of mass two
does: Charge a factor of at least 11/2 in squared covolume per independent coordinate constraint.
use_when: Moment inequalities allow excess multiplicity at an integer eigenvalue and sparse rows constrain its integer eigenvectors.
kind: bound
field: Extremal graph theory
status: proved
checked: Both mass partitions, section identity and trace bound by Codex (hand check)
source: https://hexagonmath.org/2612.09524v1 §4, coordinate section recurrence and radial bound
found: 2026-12-29
---

## Statement

PROVED in the paper's $+8$ eigenspace. CHECKED general form. Let $\Lambda\subset\mathbb Z^N$ be a lattice, $\det\Lambda$ the determinant of its basis Gram matrix, with rank-zero value 1. Suppose for each selected coordinate $i$ every $v\in\Lambda$ satisfies $3v_i=\sum_{j\ne i}m_{ij}v_j$ with nonnegative integer coefficients of sum 2. If restricting those coordinates to $\operatorname{span}\Lambda$ has rank $r$, and $\Lambda_0$ sets them all to zero, then
$$\det\Lambda\ge(11/2)^r\det\Lambda_0.$$
The trace of the span projector on selected coordinates is at most $r$.

## Why it works

CHECKED. For each independent cut let $P$ project onto the current span and $g>0$ generate the image of its integer lattice in coordinate $i$. Add a vector of coordinate $g$ to a basis of the section. Its height is $g/\|Pe_i\|$, so the section ratio is $\|Pe_i\|^2/g^2$. Two distinct neighbors give $9v_i^2\le2(\|v\|^2-v_i^2)$ on the span. A double neighbor gives the weaker $4/13$ leverage bound but forces $2\mid v_i$ and hence $2\mid g$, reducing the ratio to at most $1/13$. Iterate, dropping dependent equations. The coordinate restriction has singular values at most one, proving the trace bound.

PROVED use. In the companion border identity $C^2=76I-4F$, eigenvalue 8 gives $Fv=3v$. Rows with zero offset and total deficit 2 have exactly the required form. Compare the lower bound with a spectral product upper bound on the original determinant.

## Limits

Taking a section differs from deleting coordinates by projection. Integrality in the double case is essential. Bounds.lean checks the double-neighbor divisibility and scalar leverage implication. No check of the sphere-packing stretch, seven histograms or final separating forms.

## Tried on

- Yang–Mills (2026-12-29), ARGUED. No use seen for continuous transfer eigenvectors. An integer charge lattice alone supplies no row equation.
- Book Ramsey numbers (2026-12-29), ARGUED, open. Identify integer eigenvalues that survive spectral moment constraints and count independent low-mass rows. Rank zero kills the gain.
