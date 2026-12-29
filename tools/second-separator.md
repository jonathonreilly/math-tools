---
name: Repeat region growing inside the deleted set
does: Cover a graph by two unions of separated small pieces and a quadratically smaller residue.
use_when: A hereditary property holds on ambient balls but may fail after restricting the model.
kind: local-to-global
field: Geometric quantum error correction
status: proved
checked: Codex checked the two partitions and optimized the growth radius by hand.
source: https://doi.org/10.5281/zenodo.25646899 §2, pp. 1–2, Lemma 1 and Theorem A
found: 2026-12-26
---

## Statement

PROVED. Let \(G\) have \(n\ge2\) vertices. Suppose a class of good vertex sets is downward closed, stable under unions of mutually nonadjacent good sets and contains every radius-\(R\) ball in \(G\), with integer \(R\ge\log n\). There is a partition into good \(A,B\) and residual \(C\) with
\[
 |C|\le n(n^{1/R}-1)^2\le 4n(\log n/R)^2.
\]
For an \([[n,k,d]]\) stabilizer code with \(k\ge1\), join qubits in a common listed generator. If every ball of radius \(r\ge1\) has size at most \(C_0r^\beta\), \(\beta>1\), the paper obtains \(d=O(n^{1-1/\beta}\log n)\) and \(kd^{2/(\beta-1)}=O(n(\log n)^{2+2/(\beta-1)})\), constants depending on \(C_0,\beta\).

## Why it works

CHECKED. Grow in the remaining induced graph until the next shell costs at most \(n^{1/R}-1\) times the enclosed ball. Otherwise \(R\) steps exceed \(n\). Set the interior aside and delete its shell. Repeat on the union of all deleted shells. Distances only increase in an induced graph, so each second interior still fits in an original good ball, and lack of edges between second interiors persists in \(G\).

CITED code inputs are the prefix correctability criterion, union rule and \(k\le |C|\) for two correctable parts. In any \(a\)-vertex subgraph use radius of order \(a^{1/\beta}\) giving pieces of size at most half. Ordering separators last recursively bounds unvisited neighbors of every prefix by \(O(a^{1-1/\beta}\log(2a))\). For a radius between \(R\) and \(2R\) add an exterior shell of size \(O(R^{\beta-1})\) by averaging. This proves correctability of radius \(R\) for a small constant times \((d/\log(2d))^{1/(\beta-1)}\). Below \(\log n\) use \(k\le n\).

## Limits

The logarithms are real losses. The paper's sharp examples use subdivided complexes. I did not verify the base code or the dual cleaning step.

## Tried on

- Yang–Mills (2026-12-26) ARGUED, failed as a direct cover. Conditional independence with a pinned separator gives no unconditional closure under separated unions, and a residue of order \(D^2\) or larger still costs too much.
