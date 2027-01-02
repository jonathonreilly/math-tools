---
name: A periodic trace bound from a rank-one minorant
does: Turn the probability of missing every rank-one cut on an ordinary loop into an upper bound on the doubled-period defect.
use_when: One repeated slab admits a nonnegative product component and the observations are periodic.
kind: decay-and-gaps
field: Positive transfer kernels
status: conditional
checked: Minimax argument by hand and finite rational counterexample bounds in Lean by Codex
source: Local derivation in ../work/periodic-cuts.md §§1–2 and 5, motivated by https://hexagonmath.org/2612.07822v1 §8
found: 2026-12-26
---

## Statement

ARGUED. Local deduction inspired by the paper's exact separators. Let $K$ be a bounded strictly positive measurable symmetric kernel on a probability space with positive semidefinite integral operator. For even $n\ge2$ take the cyclic law with density $\prod_{i=1}^n K(x_i,x_{i+1})/Z_n$, $x_{n+1}=x_1$, $Z_n=\operatorname{Tr}K^n$. Suppose $0\le u\in L^2$ and $R(x,y)=u(x)u(y)\le K(x,y)$ almost everywhere. Given the loop, mark each step independently with probability $R/K$. If $f$ is the chance of no mark and $f<1$, then
$$1-\lambda_{\max}(K)^n/Z_n\le f,\qquad
0\le\log(Z_n^2/Z_{2n})\le-2\log(1-f)\le2f/(1-f).$$
The [derivation](../work/2026-12-25/b20/periodic-cuts.md) is local. The percolation paper proves the separator recurrence in its own model.

## Why it works

CHECKED by hand. Put $H=K-R$. The missed-mark probability is $\operatorname{Tr}(H^n)/Z_n$ by multiplication. On the orthogonal complement of $u$ and of the top $i-1$ right singular directions of $H$, the operators agree and have norm at most $s_i(H)$. Hence $s_{i+1}(K)\le s_i(H)$. Even powers count all singular values of the self-adjoint residual. Sum, then retain just the largest term in $Z_{2n}$. This uses one ordinary loop and no independence of its successive states.

## Limits

An explicit [Gram product floor](gram-product-floor.md) gives a partial converse after time blocking. For the same example it meets the threshold at period 64. Entrywise domination need not give a positive semidefinite residual. An odd power can lose the negative eigenvalues by cancellation. The operator approximation must have rank one to control all but one state this way.

CHECKED. On 128 bits with counting measure take the tensor power of the two-state kernel with diagonal $4/5$ and off-diagonal $1/5$. At $n=32$ the defect is at most $256(3/5)^{32}<1/1500$, yet $f>999/1000$ for every such minorant. The entrywise square root of a nonnegative outer product has rank at most one. Its squared operator norm is its total original mass, bounded by $(9/5)^{128}$ using domination by the tensor power with entries $2/\sqrt5,1/\sqrt5$. A 31-step return entry is at most $[(1+(3/5)^{31})/2]^{128}$. Use a union bound and $Z_n\ge1$. See the [finite rational check](../work/2026-12-25/b20/PeriodicCuts.lean) for a separate crossed-entry argument and constants.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. On each of four rectangular doublings, $f\le1/3001$ suffices since the log weights sum to 15. Failed for a single microscopic product dominated before integrating the temporal links. At $\beta\ge1$ on periods at least three, [§§3–5](../work/2026-12-25/b20/periodic-cuts.md) bound the chance of any mark by $n(1-1/1999998)^{2L_1\lfloor L_2/2\rfloor\lfloor L_3/2\rfloor}$. The [neighbor test](radial-neighbor.md) also rules out a one-step product found after temporal averaging for sufficiently large $\beta$. Its two-copy overlap bound dominates the square of the mean single-mark probability. Open on equal thick projected slabs. With at least four slabs, condition on all endpoints except the two at the proposed mark. The remaining return path then factors across these endpoints. The squared operator norm of the entrywise square root of their conditional joint density bounds the conditional mark probability by the same product argument as above. If its mean times $n$ is below $3000/3001$, this attempt fails.
