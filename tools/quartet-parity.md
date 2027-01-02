---
name: Genus from parity of quartet partitions
does: Recover every subfamily genus from rooted four-label planarity bits in an extremal arrangement.
use_when: Homology directions require disjoint activating pairs and an alternating intersection form.
kind: local-to-global
field: Topological graph theory
status: proved
checked: CHECKED by Codex by cancelling determinant permutations and pivoting alternating matrices
source: https://hexagonmath.org/2612.09495v1 Theorem 1.2 p. 2, Lemmas 2.2–2.3 pp. 4–5, §4 p. 7
found: 2026-12-29
---

## Statement

PROVED. Fix an orientable rotation system on a finite connected graph covered by connected subgraphs \(G_0,\ldots,G_n\), each meeting the root \(G_0\). Write g(J) for the genus with inherited rotations of the root together with labels in J. Assume full genus \(h\ge1\) and \(g(J)<h\) whenever \(|J|<4h\). Mark four-sets Q with \(g(Q)>0\). For X let N(X) count unordered partitions into marked sets, with \(N(\emptyset)=1\). Then
\[
 g(J)=\max_{X\subseteq J,\ N(X)\ {\rm odd}} |X|/4.
\]

## Why it works

Walk differences at label changes span homology. Two independent directions sharing a label could be extended to a basis with fewer than 4h labels. The one-vertex representation therefore activates directions by pairs from disjoint label pools. Twice genus is the binary rank of the active alternating chord matrix. Each marked quartet refines uniquely to two activating pairs. For a fixed pair partition, grouping into quartets counts perfect matchings of its direction matrix. Modulo two, determinant permutations cancel with their inverses except fixed-point-free involutions. Repeated directions give identical rows. At most one pair partition with distinct directions survives, because it uses exactly two labels per represented pool. Conversely choose a pair per direction of a maximal nonsingular principal minor. Its order equals rank by successive nonsingular two-by-two alternating pivots.

## Limits

Requires the extremal smallest full witness and fixed rotations. Arbitrary overlap breaks uniqueness. The rank argument also works directly with supplied disjoint pools and alternating form. I did not verify every step constructing the embedded representation or packing bounds.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED. No direct use seen. Mod-two intersection information could label centre sectors, but changing the coupling leaves that rank unchanged while changing the weights.
