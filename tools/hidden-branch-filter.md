---
name: Spectral filtering without an eigenbasis oracle
does: Turn known-scale Hamiltonian evolution into independent coherent reward rotations with uniform initial branch weights.
use_when: The eigenvectors cannot be indexed and most excitations are much farther than the minimum gap.
kind: construction
field: Quantum algorithms
status: proved
checked: Codex checked the reward slope, invariant planes and conditional leakage
source: https://arxiv.org/pdf/2612.40272v1 §§3.1–3.3 Lemmas 3.3–3.6, Corollary 3.11 and Appendix A.7 (PDF pp. 9–14, 35)
found: 2026-12-26
---

## Statement

PROVED · Let \(H\) be Hermitian on a known \(n\)-dimensional space, \(n\ge2,\ \|H\|\le\alpha\) with known \(\alpha>0\). With controlled \(W=\exp(i\pi H/(4\alpha))\) and its inverse, an eigenstate of energy \(E\) can be tagged without changing its eigenvector, with success probability
\[
 p(E)=\tfrac12(1-\sin(\pi E/(4\alpha))).
\]
For \(E>E_0\), the reward gap divided by \(E-E_0\) lies in \([\pi/(8\sqrt2\alpha),\pi/(8\alpha)]\). The paper obtains for unique ground energy \(E_0\), \(0<\epsilon,\delta<1/3\), ground-state population at least \(1-\epsilon\) with probability at least \(1-\delta\), in expected controlled queries of order
\(\alpha(\sum_{j>0}(E_j-E_0)^{-2})^{1/2}\)
up to polylogarithmic factors in dimension, inverse errors and inverse scaled gap. Count multiplicities. The algorithm need not be given the gap or a trial state.

## Why it works

CHECKED · Hadamard, controlled \(iW\), Hadamard give zero-bit probability \(|1+i e^{i\pi E/(4\alpha)}|^2/4\). Differentiate on the promised energy interval. A maximally entangled pair has expansion \(n^{-1/2}\sum_j\overline{\phi_j}\otimes\phi_j\) in any eigenbasis. For tagging unitary \(U\), reflecting about the image under \(U\) of the zero-ancilla subspace is a direct sum of reflections about the tagged branch vectors. The success reflection preserves the same orthogonal planes. Their signed product rotates by \(2\arcsin\sqrt{p_j}\) up to orientation.

PROVED · Bracket the top two rewards adaptively and use progressively finer phase estimates, stopping early far from threshold. The squared time is averaged with weights \(1/n\) before amplification. CHECKED · Conditional on a good bracket, acceptance at least \(1/2\) on the best branch and at most \(a^2\) on each other gives conditional leakage at most \(2na^2\).

## Limits

Only the local algebra and leakage were checked. I did not audit the capped amplification, tail costs, or imported variable-time results. Query complexity omits oracle synthesis. Degeneracy changes the target. The stationary-state variant of Theorem 5.4 explicitly needs a phase lower bound.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED · Failed as a trace certificate. In a finite truncation let \(N\) excitations sit at energy \(E_0+\Delta\). A perfect ground state still leaves trace excess \(Ne^{-D\Delta}\) at time \(D\). The cost also contains \(\sqrt N/\Delta\). Check multiplicities and truncation tails before using any preparation result.
