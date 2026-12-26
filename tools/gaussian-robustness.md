---
name: Exact signed Gaussian cost of a parity phase
does: Decompose an encoded two-qubit pure state into five Gaussian projectors with optimal total absolute weight.
use_when: An impurity phase acts on a Gaussian state and sampling cost depends on the actual input.
kind: bound
field: Quantum information
status: proved
checked: CHECKED by Codex via the logical determinant and phase averaging
source: https://arxiv.org/pdf/2612.41324 · §IV B Theorem 1, Appendices D–E, pp. 26–28
found: 2026-12-26
---

## Statement

**PROVED.** Encode each logical bit by $0\mapsto00,\ 1\mapsto11$. For a normalized pure two-bit state with coefficient matrix $M$, the minimum $\sum|c_i|$ in a real signed expansion of its encoded projector by normalized pure fermionic Gaussian projectors on four modes is $1+4|\det M|$. Gaussian states here include both parity sectors, generated from occupation states by linear transformations of Majoranas. For logical inputs $(\cos\theta_j,\sin\theta_j)$ in product followed by $e^{i\alpha Z\otimes Z}$ this gives
$$1+2|\sin(2\alpha)\sin(2\theta_1)\sin(2\theta_2)|.$$

## Why it works

**CHECKED.** Local logical rotations are Gaussian on each even pair. Schmidt reduction gives $a|0000\rangle+b|1111\rangle$ with $a,b\ge0$, $ab=|\det M|$. For the phase gate the determinant contains $e^{2i\alpha}-e^{-2i\alpha}$. With $\omega^3=1,\omega\ne1$, form $v_r=(\sqrt a|00\rangle+\omega^r\sqrt b|11\rangle)/\sqrt{a+b}$. Average projectors of $v_r\otimes v_{-r}$ over three residues with total weight $(a+b)^2$. Only the target projector and two extra diagonal terms on $0011,1100$ survive, each extra of weight $ab$. Subtract both.

For $\Omega=|0000\rangle+|1111\rangle$, $|\langle\Omega,g\rangle|\le1$ for pure Gaussian $g$. Odd parity gives zero. **CITED** Gaussian pair normal form reduces even parity up to number-preserving rotations to two pairs with angles $x,y$. The overlap is bounded by $|\cos x\cos y|+|\sin x\sin y|\le1$. Thus positive coefficients must sum to at least $(a+b)^2$ and the trace fixes the negative weight. Sampling proportional to absolute weight and restoring sign and norm yields an unbiased estimator.

## Limits

Each adaptive step multiplies the worst-case absolute bound by up to three. Variance can scale like the square of that product. This is a state decomposition. I did not independently derive the general Gaussian normal form or check the circuit benchmarks.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** No direct use seen. Even a small fixed excess over one per plaquette would give a divergent product estimate under refinement.
