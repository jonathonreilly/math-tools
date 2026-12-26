---
name: Dual face labels for Hamilton path rotations
does: Select a family of Hamilton paths with rotation degree determined by a two- or three-face allowance at the endpoint.
use_when: The usual parity proof fails because vertices have mixed degree in a plane graph.
kind: counting
field: Planar graph theory
status: proved
checked: Reader checked the switch cases, sector capacity and endpoint parity by hand
source: https://arxiv.org/pdf/2612.40843 §5 Lemmas 5.1–5.2 and proof of Theorem 1.5, pp. 17–21
found: 2026-12-26
---

## Statement

PROVED. Let $G$ be a finite simple 2-connected plane graph, $a$ a start vertex. For $v\ne a$ choose two or three incident faces $B_v$ so that for each edge $uv$ avoiding $a$, both incident faces lie together in $B_u$ or together in $B_v$.

Take all Hamilton paths starting at $a$, allowing the next vertex $w$ to vary. For each such $P$ form the dual tree of edges outside $P$, rooted at the face immediately clockwise from $aw$ at $a$. Label each nonpath edge by the child face of its dual edge. Let $D_P(v)$ be the incident faces left after removing labels of incident nonpath edges. Retain $P$ if $D_P(v)\subseteq B_v$ for every $v\ne a$.

Within retained paths, join paths related by adding an unused edge $zx$ from the final vertex $z$ and deleting the edge $xy$ to the successor of $x$, reversing the suffix. The degree of $P$ is exactly $|B_z|-1$. In particular the number ending at any of the two-face vertices, counted collectively, is even.

## Why it works

CHECKED. A nontree edge is the only dual crossing in the complement of the path across its fundamental cycle. Euler counting gives the tree. Labels are distinct, so $|D_P(v)|=\deg_P(v)$. At the earlier endpoint of an unused edge the label is the incident face toward its successor, in the sector avoiding its predecessor, since the predecessor is on the root side of the cycle. At $a$ use the immediately clockwise face. Under the switch the terminal vertex gains the label of $xz$ and the new end loses the label of $xy$. Outside the pivot sector the labels on common unused edges agree because either the earlier path direction is unchanged or the same fundamental cycle is reversed. At $x=a$ the clockwise convention keeps all common labels.

For an internal pivot take the sector from $xy$ to $xz$ avoiding the predecessor edge. Intermediate edges go into the suffix by planarity. Their labels shift one face across each edge, preserving the full used sector at $x$. Its two unused faces already occupy two slots in $B_x$, leaving no room for both sides of any intermediate edge. The other endpoint must allow both, so the shift there is harmless. Thus exactly the labels in $B_z\setminus D_P(z)$ enable switches. Apply the handshake lemma.

## Limits

The coverage condition on face pairs is essential to the argument. For the paper's minimal counterexample every unused edge touches a cubic internal vertex. Give these vertices all their faces. For each internal vertex allow its two unused faces and cover both sides of the next path edge if either is already unused there. Otherwise both are unused at its successor by label injectivity. Give the target two faces including its unused one. This forces another path to that target. I did not verify other graph classes.

## Tried on

- Sheehan's conjecture on uniquely Hamiltonian 4-regular graphs (2026-12-26), ARGUED. Try a surface embedding. On genus $g$ the complementary dual has $2g$ excess edges, so the tree-label count fails immediately for positive genus. A repair must control those edges.
- Yang–Mills (2026-12-26), ARGUED. No use identified. Parity alone is insufficient for a real weighted trace.
