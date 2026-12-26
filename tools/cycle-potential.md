---
name: Deleting one edge to recover a conditional trace potential
does: Sum a cyclic product of conditional kernels while paying the original conditioning cost exactly once.
use_when: Every further revelation increases a potential in the transition density and decreases it in a fiber moment.
kind: multiscale
field: Conditional permutation operators
status: proved
checked: Reconstructed the closed-chain Hölder bound, signs and factorial normalization (Codex, by hand)
source: OpenAI 238 [§3, path cost and §6, adding cells outside the hook](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Conditional-coordinate-sweeps-and-analytic-transfer-September-26-2026/main.pdf)
found: 2026-12-22
---

## Statement

PROVED in a placement model. CHECKED finite version. Let $r=2q\ge2$ and let $P_j$ be doubly stochastic matrices between successive sets of size $M$ around a cycle. With entries $p_j=P_j(x_j,x_{j+1})$, $x_{r+1}=x_1$, suppose on each positive edge

$$
 p_j\le b_j e^{C_j(x_j,x_{j+1})-C},\qquad
 \|A_j(x_j,x_{j+1})\|_r^r\le L_j e^{-C_j(x_j,x_{j+1})}.
$$

Here $b_j,L_j$ are positive constants, $C$ common, and $A_j$ are compatible finite fiber maps, in cyclic product order, with unnormalized Schatten norms. Then

$$
 \sum_{x_1,\ldots,x_r}\left(\prod_jp_j\right)
 |\operatorname{Tr}(A_1\cdots A_r)|
 \le M e^{-C}\left(\prod_j b_j L_j\right)^{1/r}.
$$

Zero-weight cycles may be omitted.

## Why it works

CHECKED. Use trace Hölder, then spend only $p_j^{1/r}$ to cancel the edge potential. The remaining $\prod p_j^{1-1/r}$ is the geometric mean of the $r$ products each missing one edge. Each open chain sums to $M$. Scalar Hölder proves the bound even with repeated or transposed kernels.

PROVED application. On a product grid of size $s$ with $b$ coordinates, update each coordinate once by independent line permutations with densities in $[1/2,2]$ against uniform. Condition on $h$ disjoint paths. For each stage line of length $m$ used by $u$ paths add $\log(m^u/(m)_u)$ to $C$. Endpoints determine paths. Adding $k\le s-h$ disjoint named paths gives $C_j$ and costs at most $s^{-k}4^{kb}e^{C_j-C}$, since a line with $v$ new assignments costs at most $4/(m-u)_v$. Thus $M=(s-h)_k$ cancels the $s^{-k}$. The coefficient $4^{kb}$ remains.

## Limits

ARGUED. Bistochasticity belongs to the averaged placement bijections. Raw block traces need not have unit line sums. A mismatch of the potential coefficients leaves a configuration-dependent factor. I did not verify the entire induction supplying the fiber bound.

## Tried on

- Yang–Mills (2026-12-22). ARGUED, open and worth testing. Disintegrate a reflected slab along a sequence of coarse boundary labels. Test on a single doubled cut whether both edge sums can be normalized without changing the partition ratio, and whether the same conditional cost reappears with opposite sign in the fiber trace. A leftover factor per boundary link kills the method. The finite nonuniform version and its limitation are discussed in the [slab test](../coverage/openai.md).
