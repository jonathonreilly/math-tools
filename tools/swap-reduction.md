---
name: Random reduction for interchange generators
does: Lift scalar graph Laplacian order to every unitary permutation representation at universal cost.
use_when: A spin or permutation Dirichlet form is a positive sum of swap defects.
kind: comparison
field: Probability and quantum spin systems
status: proved
checked: Projection identity, biased sampling and final costs by Codex (hand check)
source: https://hexagonmath.org/2612.09517v1 §§4–9, especially §8 and §9 steps 1–5
found: 2026-12-29
---

## Statement

PROVED. On $n$ sites let $v,w$ be real symmetric nonnegative weights with zero diagonal, $L_w=\mathrm{diag}(w{\bf1})-w$, and $L_v\preceq L_w$. In any finite-dimensional unitary representation $\rho$ of $S_n$, put $H_w=\sum_{x<y}w_{xy}(I-\rho((xy)))$. Then $H_v\preceq146H_w$.

CHECKED by hand, conditional on the paper's matrix and elimination lemmas. The same proof with biased sampling gives $H_v\preceq(175/2)H_w$. This improvement is separate from the source theorem.

## Why it works

Take a unit tensor state with equal site dimensions, swap $P_{xy}$ and $e_{xy}=\|(I-P_{xy})\psi\|^2/2$. Use ordered sums $Q_w=\sum w_{xy}e_{xy}$. The case $n<2$ is empty. Each $x$ chooses a different site $z=z(x)$ minimizing $e_{xz}$. Then $A=\sum v_{xy}e_{xz}\le Q_w$ by degree order. Write $b_{xy}=|\sqrt{e_{xz}}-\sqrt{e_{yz}}|$ for distinct triples, zero otherwise, and $D=\sum v_{xy}b_{xy}^2$.

For a random set $S$, assign each exterior $x$ the positive square root $F_x$ of the reduced density on $S$ plus $x$, placing $x$ in a common extra slot. For exterior $x,y$,
$$\|F_x-F_y\|_F^2\le4e_{xy},\qquad z\in S\Rightarrow \|F_x-F_y\|_F^2\ge b_{xy}^2/2.$$
PROVED §§7–8. The upper estimate compares the two flattenings after aligning the complementary slots by a swap, using the squared Hilbert–Schmidt square-root bound with factor two. CHECKED the lower estimate. Left-project onto the antisymmetric part of the $z$ and extra slots. The squared norm becomes the trace of that projection against the reduced density, exactly $e_{xz}/2$. Use the reverse triangle inequality.

The exterior $v$-energy of $F$ is at most its energy for the Schur reduction of $w$ through $S$. Indeed extend harmonically for $w$, apply scalar order coordinatewise and drop edges of $v$. Eliminate a vertex $k$ by adding $w_{ik}w_{jk}/\deg_w k$ on remaining pairs, skipping isolated vertices. The octopus inequality (§5) ensures each elimination decreases swap energy. Thus the exterior matrix energy is at most $4Q_w$.

CHECKED. Include sites independently with probability $1/3$. For each distinct triple, $z$ is in and $x,y$ out with probability $4/27$, so $2D/27\le4Q_w$. The two-leaf octopus inequality gives $\sqrt{e_{xy}}\le2\sqrt{e_{xz}}+b_{xy}$, also valid on exceptions. Use $4(2a+b)^2\le80a^2+5b^2$ by the square $(8a-b)^2$. Hence $4Q_v\le80A+5D\le350Q_w$. Tensor dimension $n$ contains the regular representation on distinct symbols, so every irreducible is covered.

## Limits

No signed edge comparison is automatic. The factor is for domination, insufficient for near-isometry. The paper's unbiased averaging uses $D\le64Q_w$. I did not reprove the full octopus theorem or replay the paper's formalization. Local Lean checks in SwapCost.lean and Bounds.lean cover the square inequality, 27 outcomes and combination of costs. The latter file gives the two inequalities over ordered commutative rings.

## Tried on

- Yang–Mills (2026-12-29), ARGUED, open. On identical representation legs, compare positive exchange terms of a proposed block Hamiltonian to a graph with known coercivity. Kill the proposal if gauge projection fails to preserve the swaps or an extra physical vector survives in their common symmetric kernel. Neither a Wilson comparison nor a bound on the number of low modes follows.
- Interchange comparison (2026-12-29), ARGUED. A sharp universal constant would require reducing the loss from projecting onto a randomly retained neighbor.
