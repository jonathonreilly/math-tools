---
name: Local mixing from coherent disjoint matchings
does: Turn a superposition of pairings into a local mixture with exponentially small interference.
use_when: Each branch consists of maximally entangled pairs but their partners can change between branches.
kind: construction
field: Quantum information
status: proved
checked: CHECKED by hand, cycle count and trace distance constants
source: https://arxiv.org/pdf/2612.35684v1 Appendix B, Theorem B1, PDF p. 7
found: 2026-12-26
---

## Statement

PROVED ([B1](https://arxiv.org/pdf/2612.35684v1#page=7)). On two sets of \(m\) qubits take \(n\) perfect bipartite matchings sharing no edge pairwise. In branch \(B_r\) put a normalized Bell state with arbitrary one-qubit rotation on each edge, independently by edge and branch. Normalize \(\sum_r\alpha_r B_r\), where \(\sum|\alpha_r|^2=1\). Write \(w=\max|\alpha_r|^2,\ \eta=(n-1)2^{-m/2}<1\). For \(2\le k\le2m\) the largest trace distance of up to \(k\) sites from maximally mixed satisfies
\[
 3w/4-4\eta/(1-\eta)\le\epsilon_k\le k^2w/4+2^k\eta/(1-\eta).
\]

## Why it works

CHECKED by hand. Overlay two different matchings. Every cycle uses at least two left vertices. In a Pauli matrix element the Bell contractions give \(2^{-m}\) times at most \(m/2\) traces of products of unitaries or transposes, each bounded by two. So all off-diagonal contributions together cost at most \(\eta\), including in the squared normalization. Each local Pauli expectation changes from the incoherent mixture by at most \(2\eta/(1-\eta)\). Pauli expansion and the Hilbert–Schmidt to trace norm inequality give the \(2^k\) term. At most \(k^2/4\) internal edges are possible and each spoils only one branch. The heaviest edge sees its own pure state mixed with identity in all other branches.

## Limits

The bound degrades with \(k\). Repeated edges can make short cycles. Having an exact Hamiltonian eigenstate additionally requires mirror cancellations (Appendix C), not checked here.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED local near-agreement of several branches can coexist with different coherent states. No estimate of their transfer eigenvalues follows from these marginals. CHECKED a different use of the overlay in [five matching averages](matching-frame.md). A tree gives independent Haar labels and exact cancellation on antisymmetric pairs. The [singlet obstruction](gauge-projection-loss.md) rejects an advantage on the original links. A [forced Haar marginal](haar-witness.md) does so after tree gauge fixing at weak coupling.
