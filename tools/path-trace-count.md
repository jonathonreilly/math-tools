---
name: Neighborhood counts from an attached induced path
does: Bound the number of distinct traces on a vertex set by a polynomial independent of the forbidden arm length.
use_when: A rooted comb supplies a path with one endpoint complete to the probes and otherwise no contact.
kind: counting
field: Extremal graph theory
status: proved
checked: CHECKED by Codex on coordinate deletion, the three-layer parity argument and the three longer-arm exclusions.
source: https://hexagonmath.org/pdf/2612.08163v1 pp. 2, 7–19, Theorems 1.2, 3.2, 4.2, 5.1 and 6.1, Lemmas 3.3 and 6.2
found: 2026-12-26
---

## Statement

PROVED. In a finite simple graph exclude the induced graph made of a triangle with vertex-disjoint pendant paths of edge lengths \(1,1,k\) at its three corners, \(k\ge1\). Let \(R,P\) be disjoint vertex sets and \(e,r_1,\ldots,r_k\) an induced path outside both. Suppose \(e\) is complete to \(P\), anticomplete to \(R\), and all \(r_i\) are anticomplete to both. For one absolute \(d\), independent of \(k\),
\[
 |\{N(v)\cap P:v\in R\}|\le (|P|+\max(\alpha(G[R]),\omega(G[R]))+2)^d.
\]
For \(k=1\) the paper gives \(d=40+130\cdot2^{40}\).

## Why it works

For \(k=1\) call extra pins free if every residual word occurs with every assignment there. If \(f_j(s)\) is the maximum with \(j\) free pins and \(s\) residual ones, deleting one residual bit gives \(f_j(s)\le f_j(s-1)+f_{j+1}(s-1)\). CHECKED. Exactly the words occurring with both bits gain a free pin. Thus 40 free pins cost at most \((|P|+1)^{40}\). Partition the other pins by their neighborhoods on those 40. For each part Ramsey gives four homogeneous tags of one adjacency type. Four independent tags produce three layers using a common positive tag and one private positive tag. A triple across layers with one or three edges gives a forbidden net using the private leaves. Even parity forces the cross edges to be differences of binary labels. The clique case uses equality of the two internal edge bits when a rectangle distinguishes rows oppositely, with a separate omission count in §5.

For \(k\ge2\), a pin cannot hit just the middle pair of an induced four-path, just the bare corner of a bull, or just one leaf of a net. Each pattern joins the given path, truncated to complete the long arm. Theorem 6.1 extracts homogeneous triangular parts of paired row matrices and uses the base net result to bound the remaining projections.

## Limits

The pin graph need not be independent. Dropping the outside path drops the argument. I checked the reductions above, not all the clique-tag or ordered-pattern cases or the nested comb extraction in §§7–9.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. No evident analogue of the forbidden induced graph.
- Erdős–Hajnal conjecture (2026-12-26). ARGUED, open for nets with two long arms. Check whether a second private path can be retained during coordinate deletion before repeating the induction.
