---
name: One linear shear for branching patterns
does: Control intersections of many translated sets simultaneously when neighboring choices depend on later coordinates.
use_when: A common linear map must work for a family of nonrectangular binary trees.
kind: construction
field: Geometry of numbers
status: proved
checked: CHECKED by Codex by translation invariance and counting the branching vertices
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-single-lattice-covering-bound-of-order-n-log-n-September-23-2026/paper.pdf §6, simultaneous shear lemma
found: 2026-12-22
---

## Statement

**PROVED** Let $\pi:\mathbb R^m\to\mathbb R^m/\Lambda$ be projection onto a lattice torus with Haar probability. Measurable $U_a$ have mass at most $\eta_a>0$. For $0\le q\le D$ take finite families $\mathcal P_q$ of nonempty finite labeled point sets in $\mathbb R^q$. Given any fixed suffix, the coordinate immediately preceding it has at most two possible values differing by one when distinct. Include each nonempty last-coordinate slice with that coordinate deleted in the preceding family. If $L>\max(1,\sum_q|\mathcal P_q|)$, there are common $Z_1,\ldots,Z_D\in\mathbb R^m$ such that for all $P\in\mathcal P_q$,
$$
 \left|\bigcap_{l\in P}\big(U_{a(l)}+\pi(\textstyle\sum_{j\le q} l_jZ_j)\big)\right|
 \le L^{|P|-1}\prod_{l\in P}\eta_{a(l)} .
$$

## Why it works

**CHECKED** Fix earlier columns. For two slices with bases $v,v+1$, subtract $\pi(vZ_q)$ from both before averaging the new column in a fundamental domain. The relative displacement is Haar, so the expected intersection is the product of the slice masses. Pay a factor $L$ by Markov and union bound over that level. Unary vertices cost nothing and a tree with $k$ leaves has exactly $k-1$ binary vertices.

## Limits

**ARGUED** Form real multiples before projection. Arbitrary real sibling gaps need not give a uniform relative displacement. If $L\eta_a$ is large the estimate can be vacuous. No independent check of the volume estimates that feed the shear.

## Tried on

- **ARGUED** Yang–Mills (2026-12-22), no direct use seen. The seam variables are neither free Euclidean translations nor a family of such suffix trees. A check on the center alone misses center-neutral states.
