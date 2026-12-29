---
name: Two-spin-flip floor under local changes of basis
does: Isolate matrix entries whose total modulus cannot be removed by single-site rotations.
use_when: One needs a uniform lower bound on absolute off-diagonal weights in a spin comparison.
kind: bound
field: Quantum many-body theory
status: proved
checked: Codex checked the two amplitudes and obtained interlacing by a plane intersection.
source: https://hexagonmath.org/2612.06697v1 §3 cofactor theorem and variational ceiling
found: 2026-12-26
---

## Statement

PROVED. Let $H=\frac14\sum_{ij}\sigma_i^t J_{ij}\sigma_j+\sum_i B_i\cdot\sigma_i/2$ with Pauli triples, real fields and one aggregate real $3\times3$ matrix per edge of a finite simple graph. In any product of single-spin bases let $M=O_i^t J_{ij}O_j$ be the rotated matrix and $C$ its $xy$ block. For the two entries flipping both endpoints of this edge,
$$|H_{00,11}|+|H_{01,10}|=\tfrac12\|C\|_{\rm op}\ge\tfrac12 s_{\min}(J_{ij}),$$
with spectators fixed. Thus replacing off-diagonal entries by negative moduli gives a comparison Hamiltonian with ground energy at most $-\sum_{ij}s_{\min}(J_{ij})/4$.

## Why it works

CHECKED. Four times the amplitudes are $C_{11}-C_{22}-i(C_{12}+C_{21})$ and $C_{11}+C_{22}+i(C_{12}-C_{21})$. Their moduli before dividing by four are the sum and absolute difference of the singular values in some order. Take a unit vector in the input plane annihilating the last row of $M$. No output is lost on it. Distinct edges flip distinct pairs. The uniform positive trial state counts both directions and $2^{|V|-2}$ spectator choices. The diagonal averages to zero.

## Limits

A sign-cost lower bound additionally needs the true energy or free energy separated from this ceiling. The floor vanishes for rank-deficient bonds. Entangling basis changes invalidate the single-site formula. No checks of thermodynamic benchmark constants.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct use. A lower bound on discarded signs does not control a positive Wilson transfer trace. The two-level local space is also absent.
