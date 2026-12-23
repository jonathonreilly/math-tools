---
name: "Vacuum commutator pencil for upper spectral bounds"
does: "Exclude a proposed lower gap by an infeasible linear matrix inequality on vacuum moments."
use_when: "The vacuum energy is extensive and separate variational upper bounds do not subtract."
kind: "decay-and-gaps"
field: "Hamiltonian lattice gauge theory"
status: "proved"
checked: "Scan author checked the sign, the vacuum cancellation and the direction of the inference."
source: "Guerrieri, Miscioscia and Rastelli, https://arxiv.org/pdf/2612.35624#page=2, equations (1)–(6)."
found: 2026-12-23
---

## Statement

Let a self-adjoint Hamiltonian have normalized ground vector $\Omega$ of energy $E_0$. Use a finite list of bosonic operators whose actions and adjoint actions on $\Omega$ have finite energy form, with all commutator expectations defined as forms. Suppose the component of $A\Omega$ off $\Omega$ has spectrum in $[E_0+w,\infty)$ for every linear combination $A$, $w>0$. Then
$$K-wS\succeq0,\quad K_{ij}=\langle[O_i^\dagger,[H,O_j]]\rangle,\quad S_{ij}=\langle[O_i^\dagger,O_j]\rangle.$$
An outer relaxation of the vacuum moments infeasible with this inequality rules out the proposed threshold.

## Why it works

With $P=I-|\Omega\rangle\langle\Omega|$, the form is the energy of $PA\Omega$ shifted by $-w$ plus that of $PA^\dagger\Omega$ shifted by $+w$, each measured from $E_0$. The vacuum contributions cancel. At fixed momentum on finite-range lattices only overlapping commutators need local moments.

## Limits

A feasible point gives no lower edge. A single self-adjoint operator makes $S=0$. Numerical infeasibility is not a dual proof. Matching continuous-time Hamiltonians to a given Euclidean cutoff is a separate problem.

## Tried on

- Yang–Mills mass gap (2026-12-23). Try as a finite-energy and sector diagnostic only. Pair a gauge-invariant local word and its time derivative. If $S$ vanishes on their span the chosen test cannot reject any threshold. Open for matched continuum data.
