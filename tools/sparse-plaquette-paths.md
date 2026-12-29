---
name: Simultaneous small-angle bounds along plaquette paths
does: Converts a one-link prediction cost and a joint action moment into exponential suppression of the largest product along a path.
use_when: A path is chosen after seeing the disorder and near-perfect local prediction requires a small angular cap.
kind: concentration
field: Lattice gauge theory
status: claimed
checked: Hand derivation in the scan, unreviewed. The original paper treats one pair in dimension three.
source: https://doi.org/10.5281/zenodo.25690991 equations (4.5), (6.1) and §6. Four-dimensional extension in arxiv-scan-2026-12-27.md §2 using plaquette-moments.md.
found: 2026-12-27
---

## Statement

ARGUED. Use periodic, homogeneous, untwisted SU(2) Wilson measure on a rectangular four-torus with all periods at least four, Haar probability and weight $\exp[-\beta\sum_p d_p]$, $d_p=1-\operatorname{ReTr}U_p/2$, $\beta\ge0$. Mark a link $e$ with two distinct incident faces. Let $\rho_i$ be maximal correlation of functions of their normalized traces conditional on all other links. Write $v$ for the opposite edge of the second face. A neighborhood includes every link of every plaquette incident on $e$ or $v$. For marks with disjoint neighborhoods,
$$
 \Pr(\forall i:\ 1-\rho_i^2\le u_i)\le\prod_i C u_i^{3/2},\quad 0<u_i\le1 .
$$
For fixed bounded-degree finite-range adjacency on marks, the expected maximum of $\prod_{i\in\pi}\rho_i$ over paths from one root with $n$ marks and distinct central links is $\le C' e^{-c'n}$, uniformly in periods and coupling. The empty maximum is zero.

## Why it works

With unit staples $a=a_1,b=a_2,\ldots,a_6$, put $B=1+\beta\sum_j(1-a\cdot a_j)$. For $\beta\ge1$ the rotation bound of §2 in the scan costs $CB^3/[\beta(1-(a\cdot b)^2)]$. Condition on everything except the opposite links. The laws then factor. In a cap of radius $\beta^{-1/2}$ about either pole the value of $B$ changes by at most $1/2$ from the pole. Jensen on a smaller cap bounds density by $C\beta^{3/2}$ times the conditional probability of the larger cap. This yields the price $Cu^{3/2}E(B^{9/2}\mid\mathrm{rest})$. Multiply before averaging. The common-direction convolution order and four-axis Hölder bound $E e^{\theta\beta\sum_{p\in F} d_p}\le(1-2\theta)^{-3|F|/4}$ for $0<\theta<1/2$ absorbs the joint product of powers. Small coupling uses bounded density directly.

A path with half its marks bad contains a separated fraction by bounded overlap. Choose $u$ so small that the joint probability beats the numbers of paths and subsets. On the remaining event the product is at most $(1-u)^{n/4}$.

## Limits

Only a maximum, or a sum with controlled total absolute path weight, is bounded this way. Repeated visits need separate treatment. The environment retains information. Analogous angular losses are compatible with massless fields.

## Tried on

- Yang–Mills (2026-12-27), ARGUED, open. Use to remove a class of exceptional paths at fixed physical scale. Test conditional closure on two adjacent faces. Passing full holonomies instead of traces fails because the common link can be recovered exactly from either matrix.
- Yang-Mills mass gap (2026-12-29), row 2755, gpt-6.3-astra max, four sessions, author only, not checked. Worked out on the Wilson field, one trial. Replace a test on a fixed axis by a small singular value of four quaternion normals. Integrate the corresponding belts under the squared gradient of an arbitrary slow mode using (1)–(4). Outcome: PROVED even for a root chosen by the gradient and a path chosen by the whole field. Conditional small probabilities by themselves do not justify this change of law. Numbers in brackets are equations of the [write-up](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/astra63-toolkit-new.md).
