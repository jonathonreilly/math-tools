---
name: Recovering block entropy from a single requested rank
does: Force an information cost across blocks even when very few labels are reported.
use_when: Adaptive noisy comparisons target one exact rank per block and the outputs alone have small entropy.
kind: bound
field: Information theory
status: proved
checked: CHECKED by hand the uniform interleaving bound, merge entropy and disjoint charges. Matching algorithm not audited.
source: https://hexagonmath.org/2612.09453v1 Lemma 4 and proof, pp. 4–5, related Lemma 2 pp. 2–4
found: 2026-12-29
---

## Statement

PROVED. Let \(n\) distinct labels have uniform random total order. Divide ranks into \(M=o(n)\) deterministic consecutive blocks of sizes \(N_b\) summing to \(n\). Request at least one specified rank label per block. Allow adaptive repeated comparisons with independent flips of fixed probability \(0<p<1/2\), independent randomization, total expected queries \(E Q=O(n\log n)\) and probability of any wrong output \(\delta=o(1)\). For the number \(Q_{\rm out}\) of comparisons between different blocks and \(C=\log2+p\log p+(1-p)\log(1-p)\),
\[
 C\,E Q_{\rm out}\ge\log(n!/\prod_b N_b!)-o(n\log n).
\]

## Why it works

CHECKED. Augment the transcript by same-block flags and join the endpoints of each internal comparison. Given the assignment, transcript, seed and each component's internal order, interleavings within a block remain uniform. The reported label's component of size \(s\) occupies the required position with probability \(s/N_b\), an upper bound on correctness. Thus \(E(N_b-s)\le\delta N_b\) with zero size for a wrong block. Only \(M+n\delta\) components in expectation need block indices. Residual entropy costs at most \((M+n\delta)\log M\).

For the information upper bound generate internal orders by independent continuous priorities independent of assignments. Reveal them for free. Internal answers given flags have zero further information, external ones at most \(C\). A flag is known if already connected, otherwise a positive flag merges components. With \(R\le n\) merges, the flag cost is at most \(EQ\,h(ER/EQ)=O(n\log\log n)\) for binary entropy \(h\), by conditional entropy and Jensen. Thus a separate within-block lower bound can be added without double counting.

## Limits

The posterior interleaving uses the uniform order and no cross-block dependence on internal positions. An unordered set alone need not certify a named rank. The scale of the error term may swamp small block entropy.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED, no direct use. Gauge constraints couple relative orderings even after disconnected regions are identified.
