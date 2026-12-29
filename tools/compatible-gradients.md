---
name: Compatible lists from conditional gradients
does: Turn local variance into bounded lists hit simultaneously by one allowed configuration.
use_when: Separate observers see only their own block but the full gradient belongs to one signed incidence hull.
kind: local-to-global
field: Geometric hardness of approximation
status: proved
checked: CHECKED by Codex by direct one-coordinate integration and the convex hull inequality. The graph construction is outside this check.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-Factor-Two-Hardness-Threshold-for-Vertex-Cover-September-23-2026/paper.pdf §§4, 6–7, gradient rule, cube variance and pair decoding.
found: 2026-12-26
---

## Statement

PROVED · In the restricted finite-question experiment of §5 (see star-variance), take \(h\) independent uniform \(r\)-cube weights \(s_j\in[-1,1]^r\) independent of the questions. For each joint question tuple let \(f\) be continuous piecewise affine with finitely many pieces. Suppose its gradient \(g\) lies almost everywhere in the convex hull of \(\pm v_I\), where the \(v_I\) are joint allowed zero-one incidence vectors with at most one slot per block. Valid slots in block \(j\) depend only on its question \(u_j\). Put \(H_j=\mathbb E[f\mid u_j,s_j]\). If
\(\sum_j\mathbb E_{u_j}\operatorname{Var}_{s_j}H_j\ge2\beta h\), \(\beta>0\), there are lists \(L_j(u_j,s_j)\) of at most \(\lfloor 2/\beta\rfloor\) valid slots with
\[
 \mathbb E\max_I\#\{j:v_I\text{ selects a slot in } L_j\}\ \ge\ \beta h/2 .
\]
The paper takes \(\beta h=4\). If a pair hit requires satisfying a test of value at most \(\sigma\) after all other randomness is fixed and the two questions are the only changing local inputs, the upper bound is \(1+\binom h2\lfloor2/\beta\rfloor^2\sigma\).

## Why it works

PROVED · One way to produce the hull is to norm by the maximum absolute compatible sum. Take half the difference of distances to a finite set's negative and itself, after inserting the weight blocks linearly. Each distance is a minimum of maxima of affine pieces with signed incidence slopes. The half-difference keeps the gradient in their convex hull. Set it to zero on exceptional ties.

CHECKED · The block \(\ell^1\) bound of one permits differentiation of the conditional mean almost everywhere by dominated convergence and Fubini. On one interval use \(\operatorname{Var}H=\mathbb E(H(x)-H(y))^2/2\) and bound the squared difference by \(2\int_{-1}^1|H'|^2\). Tensorize to obtain \(\operatorname{Var}H_j\le2\mathbb E\|\bar g_j\|_2^2\), \(\bar g_j=\mathbb E[g_j\mid u_j,s_j]\). Keep entries with magnitude at least \(\beta/2\). Discarded squared mass is at most \(\beta/2\) per block. On kept entries conditional Jensen bounds squared mass by conditional absolute mass of the **full** gradient. For the realized lists its total is convex in that gradient and at most the largest hit count. For the upper bound use \(z\le1+\binom z2\) and union bound over list ranks for each pair.

## Limits

The same full gradient must witness all blocks. Averaging separately over incompatible versions breaks the last step. Pair decoding requires fixed local list functions before revealing the test.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, untested. A list of seam representation labels would need a common incidence hull for normalized derivatives. Check a single intertwiner admitting multiple occupancies. If the block absolute sum grows with truncation, the list guarantee is lost. No direct estimate of the partition ratio follows.
