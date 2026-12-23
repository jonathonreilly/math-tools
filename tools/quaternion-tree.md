---
name: Reducibility from one independent quaternionic cycle
does: Force a common complex reducing subspace for a block matrix using a spanning tree and one residual holonomy.
use_when: Two antiunitary symmetries yield quaternionic edge blocks and few independent cycles.
kind: rigidity
field: Matrix analysis
status: proved
checked: CHECKED here, quaternion normalization and the two-cycle obstruction by hand
source: https://arxiv.org/pdf/2612.31952v1 §3.3, Lemma 3.3.38 pp. 212–213 (PDF 219–220), equation (3.3.116)
found: 2026-12-22
---

## Statement

PROVED (step isolated from Lemma 3.3.38). On $\bigoplus_{i=1}^m\mathbb C^2$, $m\ge1$, let $B=H+L$ with $H$ real scalar on each diagonal block and zero elsewhere. Let $L^\dagger=-L$, $L_{ii}=0$, and each off-diagonal block have form
\[
 Q=\begin{pmatrix}a&b\\-\bar b&\bar a\end{pmatrix}.
\]
Join $i,j$ if $L_{ij}\ne0$. If each connected component has at most one independent cycle, a block-diagonal change by $SU(2)$ matrices makes every block diagonal in its two coordinates. Thus $B$ has two orthogonal reducing spaces of dimension $m$. In particular a bipartite support graph on at most four vertices suffices.

## Why it works

CHECKED $Q^\dagger Q=(|a|^2+|b|^2)I$ and $\det Q=|a|^2+|b|^2$. Starting at a root with $g_i=I$, set $g_j=(Q/\sqrt{\det Q})^\dagger g_i$ along outward tree edges. Then $g_i^\dagger Qg_j$ is a positive scalar. A common rotation of the component diagonalizes the last normal block without disturbing tree edges. The reverse directions follow by skew adjointness. A connected bipartite graph on at most four vertices has at most as many edges as vertices. The paper gets bipartiteness from an involution commuting with the Hermitian part and reversing the skew part, using paired vectors for a commuting antiunitary of square $-I$.

## Limits

With more chords, simultaneous diagonalization by this construction is equivalent to pairwise commutation of the residual normalized blocks. CHECKED a common transported line would give a common eigenline, hence also its orthogonal complement by unitarity. This concerns reductions aligned with the blocks. I did not check the 587-pattern catalogue or the external low-dimensional classification.

## Tried on

- Yang–Mills (2026-12-22) — CHECKED a single-cycle transport test is blind to a genuinely noncommuting pair. On two plaquettes sharing an edge, tree-gauge the links and put $i\sigma_1,i\sigma_3$ on the two chords (Pauli matrices). Their group commutator is $-I$. ARGUED test a two-loop penalty on physical blocks by comparing the two tori after subtracting bulk contributions. Reject any deduction from this local example alone. Flat or aligned holonomies have zero penalty, and the example gives no bound on their weight. [The conditional test in coverage](../coverage/2026-12-22.md) shows a long thin pair becomes nearly scalar throughout the upper transfer band. This rules out that bounded detector.
- Matrix symmetry thresholds (2026-12-22) — PROVED use in the paper to exclude the joint negative-square obstruction in the first eight-dimensional skew block. Test a five-vertex bipartite graph with two independent cycles next.
