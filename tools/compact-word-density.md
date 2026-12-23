---
name: "Compact smearing in an unbounded field word"
does: "Extend cyclicity from Schwartz words to compactly supported words by closing the graph of a single slot."
use_when: "A product of fields is defined on a common core but continuity is given only for a single field applied to a domain vector."
kind: "local-to-global"
field: "Axiomatic quantum field theory"
status: "conditional"
checked: "Scan author checked the complex linearity, invariance, adjoints and temperedness in the pinned W1 definition and supplied the hand deduction. No Lean check."
source: "Lucas and Claude §§3–5, https://github.com/michaelClucas/WightmanToAlgebra/blob/3e6c6824432d4c03dee9b4784f08b34192e94551/BLOCKERS.md#L12-L24 and https://github.com/yang-mills-group/OpenAI-YM-20261028/blob/3456e5e75cf8d4cd558955a5c7638fba2d68f464/PublicTheory.lean#L105-L142."
found: 2026-12-23
---

## Statement

Let $D$ be a dense linear subspace of a Hilbert space $H$ containing $\Omega$. For every label let $\phi(f):D\to D$ be linear, linear in $f\in\mathcal S(\mathbb R^d)$ and norm continuous in $f$ for each fixed domain vector. Assume every field has a formal adjoint preserving $D$, and vacuum words span a dense subspace of $H$. Then words with every test in $C_c^\infty$ also span a dense subspace.

## Why it works

Fix all but one slot, so the map is $F(f)=B\phi(f)v$, with $B$ a fixed prefix. If $f_j\to f$ and $F(f_j)\to h$, testing against $u\in D$ moves $B$ to its formal adjoint, so $\langle u,h\rangle=\langle u,F(f)\rangle$. The graph is closed. The Fréchet closed graph theorem gives continuity. A vector orthogonal to compact words is now orthogonal to words with one arbitrary slot by density, and then to every word by induction.

## Limits

The conclusion concerns the closed span over all bounded regions. It says nothing about one fixed region, time-slice generation, spectral projections commuting, or existence of the fields.

## Tried on

- Yang–Mills mass gap (2026-12-23). Worked as a hand implication at the pinned W1 interface. Check the domain of the reversed prefix first. If an adjoint leaves the domain this proof stops. The repository's formal obligation B2 was not replayed.
