---
name: Nested Hamming balls as cut certificates
does: Lower-bounds total cut weight from separated membership patterns with integer radii.
use_when: Several nearly minimal cuts admit apparently independent local modifications.
kind: counting
field: Graph algorithms
status: proved
checked: CHECKED here edgewise and on the sharp five-vertex example
source: https://arxiv.org/pdf/2612.41440v1 §5, Lemma 5.6 and following example, p. 48
found: 2026-12-26
---

## Statement

PROVED. In a finite undirected nonnegatively weighted graph with minimum nontrivial cut \(\lambda\), let \(p(v)\in\{0,1\}^k\) record membership in \(k\) shores \(A_t\). If \(s\ge2\) realized strings \(p_i\) and positive integers \(r_i\) satisfy \(d_H(p_i,p_j)\ge r_i+r_j\) for distinct indices, then
\[
 \sum_t c(A_t)\ \ge\ \sum_i\sum_{h=0}^{r_i-1} c(\{v:d_H(p_i,p(v))\le h\})\ \ge\ \lambda\sum_i r_i .
\]
Here \(c\) sums weights across a cut. In particular three cuts each strictly below \(4\lambda/3\) cannot realize four distinct patterns of one parity.

## Why it works

CHECKED. The original sum charges an edge its weight times the Hamming distance. Replace its endpoint strings by all listed ball indicators. A one-bit move crosses at most one boundary per centre and cannot touch two different outer balls, since the balls are separated by at least two. Follow a shortest cube path. All the new cuts are proper by the realized centres.

## Limits

Strictness matters. Join each of two independent vertices to each vertex of a unit triangle by edges of weight two. Separating the two costs at least six. With them together a nonempty opposite side of size \(j\) costs \(4j+j(3-j)\ge6\). The three shores consisting of the same external vertex and one triangle vertex cost eight each and realize the four odd patterns. I did not verify the full linear-time algorithm.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct use. A centre-flux expansion would first need nonnegative additive edge costs and a minimum cost that survives entropy. Even an abelian cut model has the same packing bound.
