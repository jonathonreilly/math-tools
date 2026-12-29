---
name: An exact Hellinger test for a common decoder
does: Bounds the smallest fitting error over every random decoder by finite observation tables with a dual rejection witness.
use_when: The latent laws have already been proposed and the decoder may be too flexible to falsify by individual fits.
kind: comparison
field: Probability and statistical experiments
status: conditional
checked: Codex derived the dual and refinement by hand. Lean checked finite weak duality and the sign inequality in work/Decoder.lean.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/An-Infinite-Finitely-Presented-Simple-Amenable-Group-September-23-2026/paper.pdf §4.3, affine noise as motivation only and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Virtual-compact-specialness-of-hyperbolic-one-relator-groups-September-25-2026/paper.pdf §7, variable forms as motivation only
found: 2026-12-28
---

## Statement

**CHECKED · New extension.** This tests the fitting hypothesis in [endpoint noise](endpoint-noise-budget.md) and [Gaussian comparison](resolvent-affinity.md). The two manuscripts motivate the inputs. Neither states this result.

On standard Borel spaces let $X\sim r$ and suppose actual endpoints $p_x$ and proposed latent inputs $G_x$ have measurable densities with respect to fixed probabilities $\nu$ and $\zeta$, respectively. Put $H(p,q)=\|\sqrt{dp}-\sqrt{dq}\|_2$ with common domination. Let
\[
 e_*=\inf_Q\left(\mathbb E H^2(p_X,Q_*G_X)\right)^{1/2}
\]
over Markov kernels $Q$ from the latent space to endpoints, independent of the start. Choose finite start cells $i$ of mass $r_i>0$ and endpoint cells $j$ of mass $\nu_j>0$, partitioning up to null sets. Assign endpoint null remainders to a cell. Set $p_{ij}=\mathbb E[p_X(j)\mid i]$, $g_i=d\mathbb E[G_X\mid i]/d\zeta$. Let $e_c$ be the same infimum for this compressed start and output, retaining the entire latent input. Then
\[
 e_c^2=2-\inf_{u_{ij}>0}\left\{
  \sum_{ij}r_i p_{ij}/u_{ij}
  +\int\max_j\sum_i r_i g_i(z)u_{ij}\,d\zeta(z)\right\}.
\]
Any positive table $u$ and **upper bound** on the braces gives a lower bound on $e_*^2$. With $\tilde p_i$ of density $p_{ij}/\nu_j$ on cell $j$ and $\tilde G_i$ of density $g_i$,
\[
 e_c\le e_*\le e_c+
 (\mathbb E H^2(p_X,\tilde p_{i(X)}))^{1/2}+
 (\mathbb E H^2(G_X,\tilde G_{i(X)}))^{1/2}.
\]
Along nested finite partitions generating the two measurable spaces modulo their reference laws the lower bounds $e_c$ increase to $e_*$. The upper errors need their own uniform estimate across cutoffs.

## Why it works

**CHECKED.** Decoding to a finite output amounts to a measurable simplex vector $d_j(z)$ giving $q_{ij}=\int g_i d_j\,d\zeta$. Maximize $\sum r_i\sqrt{p_{ij}q_{ij}}$. The feasible tables are compact convex by weak-star compactness of the bounded simplex in the product of the $L^\infty$ spaces and continuity against $g_i$. Here the sum is over both indices. For any $u>0$,
$2\sqrt{pq}\le p/u+qu$. Maximizing the linear part in $d$ picks a pointwise maximizing column, ties resolved by the first index.

For equality let $q^*$ maximize affinity. It is positive wherever $p$ is positive. Otherwise mixing in a small uniform output gains order $\sqrt\epsilon$ there and loses at most order $\epsilon$ elsewhere. The one-sided derivative along every feasible segment shows $q^*$ maximizes the linear objective with $u_{ij}=\sqrt{p_{ij}/q^*_{ij}}$ on positive target cells and zero elsewhere. Approximate these zeros from above. This gives the displayed dual including zero cells.

Mixture convexity of $H^2$ and data processing give the lower comparison for each decoder. For the reverse, use a compressed decoder and sample from $\nu$ restricted and normalized inside its output cell. The compressed error is unchanged on lifted inputs and targets. Insert the two true laws by the triangle inequality in joint $L^2$ and contract the input discrepancy through this same decoder. The lifted densities are conditional expectations on the product spaces, so $L^1$ convergence and $H^2\le\|p-q\|_1$ give the limit.

## Limits

Discretizing the latent variable before maximizing can give a **false rejection**. It decreases the integral of the maximum by Jensen. If one only has cell averages of $g_i$, add at most $\sum_i r_i\max_j u_{ij}\|g_i-\bar g_i\|_1$ to that discretized integral for a valid upper bound. Failing a decoder test excludes only that latent model and cost allowance.

## Tried on

- **CHECKED · SU(2) Wilson boxes (2026-12-28), exact obstruction, size open.** Use the signs of the fundamental traces of the same winding spatial loop on the two cuts. Flipping links through one transverse plane on every time slice by $-I$ leaves each plaquette unchanged and reverses both signs. Haar absolute continuity removes ties. Under the normalized squared half-slab law the sign table has uniform marginals and correlation $\rho$. If $G_x$ is invariant under that flip then $g_+=g_-$ and no decoder can do better on the table than a uniform sign. Thus $e_*^2\ge 2-\sqrt{1+\rho}-\sqrt{1-\rho}\ge\rho^2/4$. Reject a center-blind [affine fit](endpoint-noise-budget.md) already at $|\rho|>1/\sqrt{1501}$ with the equal directional budget. No Wilson value of $\rho$ was estimated.
- **CHECKED · Sharp distinction (2026-12-28), worked.** With only the signs observed and density $1+\rho xy$ relative to two uniform signs, the true purity loss is $\rho^2/2$. At $\rho=3/100$ it passes $1/1501$ although every center-blind affine fit fails the stated sufficient test. The same example can be placed on SU(2) by taking the sign of the trace. See [the worked calculation](../work/transfer.md).
