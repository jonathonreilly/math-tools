---
name: Threshold ranks and optimal weighted minors
does: Turns a scale integral of rectangular ranks into one invertible minor paying for simultaneous small-ball constraints.
use_when: Rows have unequal tolerances and independent input coordinates have different concentration scales.
kind: algebraic
field: Multiscale probability and linear algebra
status: proved
checked: CHECKED here by triangular minor expansion in both directions, including ties and integer point counting.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-critical-Liouville-quantum-sphere-and-geometric-limits-of-FK-maps-at-q-equals-4-September-24-2026/main.pdf — §11, equality smoothing, threshold rank lemma and following proposition
found: 2026-12-22
---

## Statement

**PROVED** (§11, lower bound). For any finite real matrix $M$ with row tolerances $w_i>0$ and column scales $a_j>0$, there is a square nonsingular submatrix with
$$\sum_{j\in J}\log a_j-\sum_{i\in I}\log w_i\ \ge\
H=\int_{\mathbb R}\operatorname{rank} M[\log w_i\le t,\ \log a_j\ge t]\,dt.$$
The empty minor is allowed. **CHECKED** the maximum actually equals $H$.

**CHECKED · Integer version.** Suppose $M$ is integer, $X$ has independent integer coordinates with maximum atom $\le C_j/a_j$, and each row of $MX$ must lie in a specified interval of length $w_i$. Using a maximizing minor gives
$$P(\text{all constraints})\le e^{-H}
\prod_{j\in J}C_j\prod_{i\in I}(1+1/w_i).$$
Conditional versions suffice if the selected coordinates have the corresponding joint atom bound given the others.

**CHECKED · Optimizing after rounding.** For independent coordinates one can do better than paying for the rounding after choosing the minor. Use row costs $\log(\lfloor w_i\rfloor+1)$ and column revenues $-\log p_j$, where $p_j$ is the true maximum atom or an upper bound in $(0,1]$. If $H'$ is the same rank integral at these adjusted thresholds, the bound is simply $e^{-H'}$. Indeed each fixed integer interval contains at most $\lfloor w_i\rfloor+1$ integers, and the maximizing minor can now drop rows whose cost exceeds their gain. For a prescribed set of allowed output integers, replace the count by its cardinality. An empty set makes the event impossible.

## Why it works

**CHECKED.** Order rows by increasing $u_i=\log w_i$ and columns by decreasing $v_j=\log a_j$. Use the leftmost pivot of the first nonzero remaining row. Add earlier rows to later rows and earlier columns to later columns to clear the pivot column and row, then delete that pair from further operations. This gives a partial permutation up to nonzero factors, preserving every northwest rank. Its positive-profit pivots give a minor of profit $\sum(v_j-u_i)_+=H$ over all pivots.

Here is a direct alternative to exponential scaling. A nonzero minor after these triangular operations expands into minors of the original matrix by multilinearity. At least one nonzero term uses earlier or equal rows and columns, so its profit is no smaller. The inverse operations are triangular in the same directions. Applying the argument backwards bounds the original maximum by the reduced one too. Ties cause no loss. For integer constraints, fix unselected coordinates. Each selected output vector has at most one preimage on the selected coordinates, and each interval contains at most $1+w_i$ integers. Multiply and use the atom bound.

For example take $M=\left(\begin{smallmatrix}1&1\\1&1\end{smallmatrix}\right)$, $w=(1,2)$ and $a=(8,4)$. The rank is one on a band of length $\log8$, not two where both rows are available. The single top-left entry attains the bound. **PROVED** in the paper a forest of precise equalities contributes one independent row per nonroot vertex at a given scale. Integrating those ranks avoids choosing incompatible columns at different scales.

## Limits

Tiny widths can eat the full gain on a lattice. Rank alone does not bound continuous small-ball probabilities without determinant or density control. The paper's range bins, jump integration and survival costs are additional estimates, not checked here. The strict excess over the address entropy is a separate issue.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), open.** Sort blocked curvature constraints by tolerance and fluctuation scale after gauge fixing. Compute the threshold ranks with Bianchi relations retained and compare to the cost of specifying a bad region. Kill the idea if the rank credit comes entirely from the linear curl shared with the abelian theory, if conditioning destroys the atom or density bound, or if the continuous minors become singular with the mesh. No Wilson probability gain follows yet.
- **ARGUED · Littlewood–Offord concentration with many scales (2026-12-22), untested.** For structured integer coefficient systems compare this optimal pivot bound with additive-combinatorial bounds. It can be sharp for independent uniform coordinates, and loses when lattice spacings dominate the target widths.
