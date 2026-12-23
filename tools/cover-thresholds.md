---
name: Fibrewise threshold coupling on a graph cover
does: Descend a local binary rule while preserving marginals and never increasing disagreement on an edge.
use_when: Identifying independent randomness on lifts would otherwise change the local input distribution.
kind: comparison
field: Probabilistic graph theory
status: proved
checked: Codex checked the conditional pair law, locality, deck invariance and finite-size correction.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000216-cubic-bisection-tree-bound/cubic-bisection-tree-bound.pdf (§6, pp. 7–8, Lemmas 6.2–6.3 and Theorem 6.4)
found: 2026-12-22
---

## Statement

**PROVED**, also attributed by the source to prior challenge solutions. Give the infinite cubic tree independent standard Gaussian labels on vertices and directed arcs. Let an automorphism-equivariant Borel binary coloring read labels at distance at most \(R\) from each vertex and on arcs leaving those vertices. Write \(\nu\) for disagreement probability along an edge and \(\epsilon=|\Pr(+)-1/2|\).

On any finite cubic multigraph, including loops counted twice, there is a coloring from independent uniform vertex seeds within radius \(R\), with the same one-point law and each edge disagreement probability at most \(\nu\). The map may depend on the graph. For \(N\) vertices a bisection therefore exists with at most
\[
 (3\nu/2+\epsilon)N+2^R\sqrt N+2
\]
crossing edges.

## Why it works

**CHECKED.** Work separately on each connected component. Group all labels on the universal cover by the base vertex they project to, assigning outgoing arcs to their tails. Integrate out one entire group, keeping the other labels and previously drawn uniforms fixed. For *every* tree vertex replace its binary output by the indicator that the same new uniform falls below its conditional probability. Two probabilities \(p,q\) now disagree with probability \(|p-q|\), the lower bound for any joint law. Individual means are unchanged.

Iterate over the base vertices. A group outside the projected radius has conditional probabilities zero or one so it adds no dependence. Each step commutes with deck transformations in the remaining variables. Once all tree labels are gone, outputs agree on lifts. The variance of the number of plus signs is at most \(4^R N\) by independence beyond \(2R\) and a ball count. To rebalance, enlarge the smaller class by neighbors. The maximum of the current cut and 2 rises by at most one per step, including when the cut is empty.

## Limits

This is a binary agreement argument. It does not preserve the joint law, antiferromagnetic objectives or rotation covariance for continuously valued outputs. I did not replay the separate numerical certificate in §7 for the specific tree rule.

## Tried on

- **Yang–Mills (2026-12-22), ARGUED, failed as a law-preserving descent.** Descend a binary local proxy for a center-sign event from a cover. Check one plaquette law first. Shared thresholds replace two independent fair signs by identical signs when their last randomness is shared. This destroys the needed law in general. Only one-sided bounds on disagreements could survive.
- **Extremal cubic bisection (2026-12-22), ARGUED, worked for transfer.** A better unbiased finite-radius tree rule immediately improves the leading constant. A growing radius must keep \(2^R=o(\sqrt N)\).
