---
name: Conditional screening by two replicas and invariant cuts
does: Bound averaged conditional dependence using the failure probability of a local swap.
use_when: The raw variables are independent but conditioning on overlapping comparisons couples them.
kind: local-to-global
field: Probability and statistical experiments
status: proved
checked: CHECKED by Codex on conditional product weights, swap selection and the explicit union bound. Full experiment equivalence and formal archive not replayed.
source: https://hexagonmath.org/2612.07501v1 — Proof of the whole-square theorem, averaged local screening lemma · [TeX 07](../work/07.txt) line 223
found: 2026-12-27
---

## Statement

PROVED. On a finite path take iid heights \(X\in(0,1]\) with atomless law and \(F(s)=cs\) near zero. Label each edge by which endpoint, if either, is strictly less than \(s\) times the other, \(0<s<1\). Omit a central letter \(Z\), observe the nearest 20 edges on each side as \(W\) (all if shorter), and take any exterior letters \(V\). Then
\[
\mathbb E\|\mathcal L(Z\mid V,W)-\mathcal L(Z\mid W)\|_{\rm TV}=O(s^5).
\]
CHECKED. With TV defined by half the absolute sum, \(4\binom{21}{5}F(s)^5\) suffices.

## Why it works

Sample two independent arrays conditional on the same \(W\). At an edge with all four heights above \(s\), either crossing gives label zero. Choose the first such edge on each full side. Exchange the interior heights, extending to an endpoint on a short side. The unordered pairs and hence the cuts are unchanged. The product weights and both buffer constraints are invariant. This interchanges centers while preserving the first exterior. Conditional on \(W\), the second center and first exterior were independent. The successful sublaws therefore agree. Failure on one side requires a vertex cover of 20 edges by low sites of the two replicas, hence ten sites, five in one replica. Only after averaging over buffers is each replica iid. Take a union bound.

## Limits

No worst-case buffer estimate. For nonproduct weights one must charge the swap likelihood ratio on success. Even equal labels need not give equal weights.

## Tried on

- Yang–Mills (2026-12-27) · CHECKED, literal seam swap fails. Write two plaquette products split by a cut as \(AB,CD\). Take \(A=B=I,\ C=D=-I\) in SU(2). The originals are identities and both crossed products are \(-I\), so the joint Wilson weight ratio is \(e^{-4\beta}\). ARGUED, open. Test an aligned, randomized cut by measuring the total overlap loss on the entire seam at fixed physical size. A per-face constant cost is fatal.
- Critical percolation (2026-12-27) · ARGUED, untested. For a dependent observable of independent marks, look for a circuit of safe crossings. Failure to preserve circuit selection under resampling kills this coupling.
