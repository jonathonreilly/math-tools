---
name: Balanced mergers for one-sided threshold convergence
does: Derive a limit and certified lower estimates from a minimum inequality for comparable sizes and a single-step bound.
use_when: Concentration is known about a moving center and local comparisons give no matching upper estimate.
kind: local-to-global
field: Probabilistic combinatorics
status: proved
checked: CHECKED by Codex by reconstructing the block tree, weighting the proper-clause replacement and testing the missing-neighbor case.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Limiting-Satisfiability-Threshold-for-Every-Fixed-Clause-Size-September-25-2026/article.pdf §5 balanced comparisons and §2 forcing | https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Variance-of-the-Random-k-SAT-Hitting-Time-September-27-2026/article.pdf Appendix B direct comparison of proper clauses
found: 2026-12-22
---

## Statement

PROVED. Let $(u_j)_{j\ge n_0}$ be bounded real numbers with $n_0\ge1$. Suppose for constants $A\ge0,\ \delta>0$,
$$u_{r+s}\ge\min(u_r,u_s)-A\min(r,s)^{-\delta}\quad(1/3\le r/s\le3),\qquad
u_{s+1}\ge u_s-As^{-\delta}$$
for all indicated indices $r,s\ge n_0$. For integer $s\ge\max(n_0,2)$ and $N\ge s^2$,
$$u_N\ge u_s-A\left(1+\frac{(3/2)^\delta}{1-(2/3)^\delta}\right)s^{-\delta}.$$
In particular the sequence converges.

PROVED input for proper clauses. With $N=n_1+n_2,\ n_j\ge k\ge3$, compare $M$ independent trials. Local trials insert a uniform properly signed $k$-clause on distinct variables in block $j$ chosen with probability $w_j=n_j/N$. Global trials use all $N$ variables, skipping each trial independently with probability $0<\epsilon<1$. Then
$$P_{\rm global}(\mathrm{SAT})\ge P_{\rm local}(\mathrm{SAT})-M[k(k-1)/2]^k\epsilon^{-k}\sum_j w_j/n_j^k.$$

## Why it works

CHECKED. Write $N=qs+t$ with $0\le t<s\le q$. Use $t$ blocks of size $s+1$ and $q-t$ of size $s$. Halve block counts recursively. At a node with $a$ blocks, child sizes have ratio at most $2(1+1/s)\le3$ and minimum at least $as/3$. The minimum recursion charges only the worst path. Internal counts ascend from at least two by a factor at least $3/2$. Sum the series and then take the lower limit in $N$ and upper limit in $s$.

For the second bound freeze all other trials. With frozen fraction $x_j$ of the residual solution set on block $j$, a global trial kills with probability at most $(1-\epsilon)2^{-k}\sum w_j x_j^k$ by convexity. The local lower estimate uses $(x_j-(k-1)/n_j)_+^k$ instead of $(1-\epsilon)x_j^k$. Above $k(k-1)/(\epsilon n_j)$ Bernoulli's inequality suffices. Below it charge the displayed error. Telescope replacements. For $M=O(N)$ the weights remove the large-size factor even for unbalanced blocks.

## Limits

No two-sided convergence rate. Without the neighbor bound, $u_j=1$ on even sizes and zero otherwise obeys the merger with $A=0$. CITED antecedents in §5 include interpolation by Bayati, Gamarnik and Tetali and approximate superadditivity by Abbe and Montanari. The paper uses Poisson comparison, the companion also gives the proper-clause version.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · Open only if a one-sided comparison of centers at matched physical scales is found. Test first whether merging adjacent boxes pays a surface-order penalty after the extensive term cancels. Any unsuppressed seam cost or absence of an adjacent-size comparison kills this use. A limiting center by itself does not cross the target.
