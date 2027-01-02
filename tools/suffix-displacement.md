---
name: Contraction by fixed suffix differences
does: Turn a uniformly displaced family of unitary differences on nearby branches into a quantitative loss of norm.
use_when: A transfer average contains a fixed family of branches with common prefix and controlled variation.
kind: decay-and-gaps
field: Transfer operators and expansion
status: proved
checked: CHECKED by hand a quantitative Hilbert-space version by the pairwise variance identity. Congruence expansion is cited.
source: https://hexagonmath.org/2612.09459v1 §2.2, (2.5), p. 6
found: 2026-12-29
---

## Statement

PROVED there by near equality. CHECKED quantitative version. Let \(p_i\ge0\) sum to one on a finite family, \(U_i\) be unitary on one Hilbert space and \(\|f_i\|\le1\). For a nonempty selected family \(I\) suppose \(p_i\ge a>0\), \(\|f_i-f_j\|\le\eta\) for \(i,j\in I\), and for every unit \(v\) some \(i,j\in I\) have \(\|U_i^{-1}v-U_j^{-1}v\|\ge\kappa>\eta\). Then
\[
 \Big\|\sum_i p_i U_i f_i\Big\|\le1-\tfrac a4(\kappa-\eta)^2 .
\]

## Why it works

CHECKED. Take \(v\) along the sum, arbitrary if zero. The weighted squared distances to \(v\) sum to at most twice the norm deficit. The two selected distances sum to at least \(\kappa-\eta\) by unitarity. Their squared sum costs at least half its square. PROVED in the application, freezing a long prefix shrinks the variation of the input functions. Undoing a final digit pair leaves a common unitary factor. Differences of the last pairs generate elementary shears when digit differences have gcd one. CITED Bourgain–Varjú expansion supplies displacement off invariant vectors. A separate derivative estimate closes contraction in the function norm.

## Limits

Neighborhoods can replace atoms if the hypotheses hold for their averages with controlled errors. An invariant vector makes κ zero. The estimate is for a norm, without a bound on multiplicity or a trace.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED, priority test for S1a. Seek conditional blocks of fixed physical diameter with positive branch masses and relative SU(2) holonomies moving every relevant vector after common transport. Test the singlet first. Global conjugations act identically on gauge invariants, so this version fails. A useful version needs relative internal reroutings within the singlet, a cutoff-uniform mass and a trace estimate. Commutator differences would be trivial in U(1).
- CHECKED reduced test. In two copies of the three-dimensional adjoint representation, the unit tensor $\sum e_i\otimes e_i/\sqrt3$ is fixed by simultaneous rotations. On the second factor alone take the identity and the three half-turns about orthogonal axes. Their matrices sum to zero, so for any unit tensor the six squared pair distances of the four images sum to 16. One distance is at least $\sqrt{8/3}$. In quaternion notation $[j,\exp(-\pi i/4)]=i$ with $[a,b]=aba^{-1}b^{-1}$, and cyclic permutations give the other two lifts. This is genuine relative displacement in this representation. It fails on the full family of spins. For example the traceless quadratic $x^2-y^2$ is fixed by all four rotations. A Wilson test would also have to give neighborhoods of the branches sufficient conditional mass.
- Zaremba’s conjecture (2026-12-29) — ARGUED, supplies a mixing ingredient for restricted digits. Congruence equidistribution alone cannot give each denominator.
