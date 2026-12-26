---
name: Stabilizer purity from four interaction relations
does: Reduce a fourth Pauli moment to a sum exponential in the nullity of restricted supports.
use_when: A pure stabilizer is acted on by commuting Pauli rotations with many independent supports.
kind: counting
field: Quantum information
status: proved
checked: CHECKED by hand the phase table, normalization and one independent rotation.
source: https://arxiv.org/pdf/2612.39792v1 §II (3)–(8), Methods A2–3, supplement S2
found: 2026-12-26
---

## Statement

PROVED. For $N$ qubits evolve a pure stabilizer by $\prod_a\exp(-i\theta_a P_a)$ with commuting Hermitian Pauli strings and real angles. CITED inputs are simultaneous Clifford diagonalization and stabilizer normal form. In that basis absorb signs into the angles, write $P_a=Z^{s_a}$ and the occupied bit strings as $x_0+Ry$ over $\mathbb F_2$, with $R$ injective. Replace $s_a$ by $R^Ts_a$ and $\theta_a$ by $(-1)^{s_a\cdot x_0}\theta_a$. Drop zero supports, sum angles on duplicates and call the remaining column matrix $S$ with $m$ columns. Put $C=\ker S$.

For the final state,
$$2^{-N}\sum_{P\in\{I,X,Y,Z\}^{\otimes N}}|\langle P\rangle|^4
=\sum_{g_1,\ldots,g_4\in C}\prod_{a=1}^m b_{(g_{1a},\ldots,g_{4a})}(\theta_a),$$
$$b_k(t)=1_{k=0}+\big[(e^{8it}-1)(-1)^{k\cdot1010}+(e^{-8it}-1)(-1)^{k\cdot1101}\big]/16.$$

## Why it works

The diagonal Clifford encoding the initial phases commutes through the rotations and drops out by Pauli permutation. The remaining free bits start uniform. Summing the Pauli sign masks forces even parity in four replicas. Label each bit by its flip and first three output bits. CHECKED. On a flipped support the phase exponent in units of $2it$ is $z_1-z_2+z_3-z_1z_2z_3$, $z_i=(-1)^{x_i}$. Only alternating signs survive, giving the two exceptions in $b$. Averaging each bit's sixteen labels kills every nonzero incident Fourier sum, imposing four relations. For one column $b_0=1-\sin^2(4t)/4$, also obtained directly from the Bloch components $0,\cos 2t,\sin 2t$.

## Limits

There are $16^{m-\mathrm{rank} S}$ terms. Shared columns couple cycles even when sharing vertices alone would allow factorization. No check of the noncommuting weak-field expansions.

## Tried on

- Yang–Mills mass gap (2026-12-26) — ARGUED. A diagnostic on binary centre surfaces only. Test on simultaneous noncommuting plaquette holonomies. The reduction forgets their continuous relative axes, so it fails as an exact Wilson transfer formula.
