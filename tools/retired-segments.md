---
name: Coefficient prediction with terminated segments
does: Control a newly exposed layer by starts, the parent tail and a summable change in predictions.
use_when: A marked path can end before the next observation and its coefficient has unknown sign.
kind: multiscale
field: Martingale geometry
status: proved
checked: CHECKED by Codex including the likelihood factor and the information retained after termination.
source: [Atomic prediction, preparation](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Diamond-distortion-from-midpoint-and-tree-energies-September-27-2026/build/sections/direct.tex#L318-L425) · [Segment starts and terminations](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Diamond-distortion-from-midpoint-and-tree-energies-September-27-2026/build/sections/direct.tex#L550-L715)
found: 2026-12-22
---

## Statement

PROVED · In a finite rooted forest use the polar norm of $\rho(f)=\sup(\sum_I f(I)^2)^{1/2}$ over disjoint ancestor intervals $I$, where $f(I)$ sums entries. Let $Z=\sum_I\lambda_I1_I$ be a random disjoint interval sum on a finite space, $\sum\lambda_I^2\le1$ pointwise. Expose a fair binary history, allowing additional hidden randomness even at the end. Write $U_i=E_iZ$ for conditional means, $H_i$ increasing deterministic ancestral sets, $J_i=H_{i+1}\setminus H_i$. Suppose $\|1_{H_i^c}U_i\|\le e$ pointwise on a block $r\le i<r+L$. Put $b=E\sum_{\min I\in H_{r+L}\setminus H_r}\lambda_I^2$. Then there exist $g_i\ge0$ with $\sum_{\rm block}g_i\le1$ such that for every $i$ in the block,
$$
\big(E\|1_{J_i}U_{i+1}\|^2\big)^{1/2}\le 2e+3\sqrt b+\sqrt{g_i}.
$$
Over $N$ consecutive disjoint blocks of length $L$ there is a layer with bound $2e+3/\sqrt N+1/\sqrt L$ if the same parent bound holds throughout.

## Why it works

Call an interval starting in $H_r$ old. Give each sample–old interval pair the sample's mass, without dividing by the interval count. Predict $\lambda$ by its mean $m_i$ given history and either first vertex outside $H_i$ or, if finished, its last vertex with a separate tag. These partitions refine because the ancestor chain reconstructs earlier statuses. The next tag determines the whole layer piece. Thus replace $\lambda$ there by $m_{i+1}$ and charge the difference from $m_i$ to $g_i=\int|m_{i+1}-m_i|^2$. Orthogonal increments give the budget. Disjoint intervals have polar norm at most the coefficient Euclidean norm, so conditional Jensen gives $\sqrt{g_i}$.

At a parent let $p_v$ be the probability of an old entry at first exterior vertex $v\in J_i$. The vector of $p_vm_i(v)$ has $L^2(\ell_2)$ norm at most $e+\sqrt b$ by restriction to this antichain and subtraction of new starts. At a child each probability is at most $2p_v$. The resulting intervals start in disjoint subtrees, so convex averaging costs at most twice that bound. New starts cost another $\sqrt b$. Each start belongs to at most one block.

## Limits

The factor two is for the history law, independent of the mass of the pair space. Unequal splits with minimum conditional probability $p>0$ cost $1/p$. Forgetting the endpoint when a segment dies destroys refinement. The prediction budget restarts on each block.

## Tried on

- Yang–Mills mass gap (2026-12-22) · ARGUED Open as a diagnostic. For a proposed decomposition of signed sheet amplitudes, record a sheet's last boundary state even after closure and price starts only once. Test one merger of two sheets. If the later mark cannot reconstruct the earlier exit or the interval synthesis norm grows with the mesh, stop. No such Wilson representation established.
