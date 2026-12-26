---
name: A simplex lift that defeats residue refinements
does: Extend every scalar feasible energy to a Gram matrix meeting all cyclic difference caps.
use_when: A proposed improvement adds positive semidefiniteness and aggregate shift bounds to a scalar relaxation.
kind: counterexample
field: Semidefinite relaxations in additive combinatorics
status: proved
checked: CHECKED by Codex by diagonalizing the lift and testing both types of shifts.
source: https://arxiv.org/pdf/2612.41028v1 — §3, Theorem 3, (12) and Remark 1
found: 2026-12-26
---

## Statement

PROVED. Let $q\ge2$ be integral, $B,H\ge0$, $0\le E\le H+B$. There exists a real positive semidefinite $q$ by $q$ matrix $M$ of total sum $E$ such that
$$\sum_{i\bmod q} M_{i,i+s}\le H/q+B\mathbf1_{s=0\bmod q}$$
for every shift $s$. Conversely these constraints imply the scalar bound. Thus adding exactly these variables and constraints cannot improve an objective depending only on the scalar data.

## Why it works

CHECKED. With $J$ the all-ones matrix take $M=EJ/q^2+(B/q)(I-J/q)$. Eigenvalues are $E/q$ on constants and $B/q$ on their orthogonal complement. Shift sums are $(E-B)/q+B\mathbf1_{s=0}$. Conversely sum the caps and test positivity against the constant vector. Even entrywise nonnegativity can be added by replacing $B$ in the construction by $\min(B,E)$.

## Limits

Prescribed diagonals, cross-level relations or a required realization by actual translates are additional constraints. The same proof works with regular translations of a finite group because a nonidentity translation fixes no index. This extension and the nonnegative variant are CHECKED here.

## Tried on

- Yang–Mills mass gap (2026-12-26) — ARGUED, worth testing as a rejection criterion. For eight center twists of a spatial SU(2) torus, test whether a proposed relaxation uses only the total Gram sum, positivity and these translation caps. If so the lift above reproduces every scalar value. Retain actual sector traces or constraints linking different times. Open for any concrete strengthened relaxation.
