---
name: Sharp correlation cost for approximate wire synthesis
does: Bound the fidelity of many shared-index targets with one additive tensor price.
use_when: Each approximation has its own terminal set and a common comparison must survive taking products.
kind: bound
field: Arithmetic tensor geometry
status: proved
checked: Codex checked the random projection, variance and common-measure argument assuming the modular comparison.
source: "[Two errors](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Arithmetic-tensor-geometry-December-11-2026/build/main.tex#L2030-L2065) · [Correlation and simultaneous tests](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Arithmetic-tensor-geometry-December-11-2026/build/main.tex#L2373-L2459) · [Flat existence](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Arithmetic-tensor-geometry-December-11-2026/build/main.tex#L1279-L1293)"
found: 2026-12-26
---

## Statement

PROVED. Fix a dimension $k$ and real or complex tensors. Place legs at a finite set $S\subset\mathbb R^k$, grouping coincident sites. Put $\Delta(A)=\sqrt{2\pi}\,\mathbb E\max_{x\in A}g\cdot x$ for standard Gaussian $g$. In the plane this is half the convex hull perimeter, with segments charged their length. The target $Y$ is a tensor product of diagonals $\sum_{j=1}^{q_a}\bigotimes_{x\in A_a}e_j$, nonempty $A_a\subseteq S$. Set $w=\sum_a\Delta(A_a)\log_2 q_a$.

There is one averaged price $H$ additive under tensor products, nonincreasing under site-local linear maps, with $H(Y)=w$, such that every nonzero same-format $X$ of absolute Frobenius cosine $\gamma>0$ with $Y$ satisfies
$$H(X)\ge w-\Delta(S)\log_2(\gamma^{-2}).$$
A sum of $M$ local images of wire products of cost at most $c$ has $H\le c+\Delta(S)\log_2 M$. Thus $\gamma^2\le M2^{(c-w)/\Delta(S)}$ for positive diameter. Keeping $r$ of $q$ diagonal labels gives equality for one shared index across $S$ with $M=1$.

PROVED also for two errors. If $Y^{\otimes n}=Z+L+G$ with $Z$ an entrywise $2^{-b}$ multiple of integers, $G$ an entrywise $2^Q$ multiple of integers, integers $b\ge0,Q\ge1$, $\|L\|_F=o(\|Y^{\otimes n}\|_F)$, $b=o(Q)$, then a sum as above representing $Z$ with $\log M=o(n)$ needs $c\ge nw-o(n)$. Here use the supremum over prices. For the fixed target one hub supplies each leg directly, so the excess prices of $L,G$ over $nw$ are $O(n)$ uniformly. The source weights these excesses by $\alpha=\log_2(1+3\|L\|_F/\|Y^{\otimes n}\|_F)$ and $\beta=b/(b+Q)$. Both tend to zero and the three-part entropy charge is bounded. Divide by $1-\alpha-\beta$ for large $n$.

## Why it works

CHECKED. For each diagonal independently use matching random permutations and independent random signs on all but one leg, placing their product on the last. This projects in expectation onto the target line. First contract any factors supported on just one site or with size-one alphabets against their unit target directions. The normalized target overlap is preserved, the norm cannot increase and those factors have zero price. On $b$ copies, normalize the projection to $Y^{\otimes b}$. Relative variance is at most $\gamma^{-2b}$, so $\lceil\epsilon^{-2}\gamma^{-2b}\rceil$ samples suffice for relative error $\epsilon$. The paper's norm-error estimate for fixed $\epsilon<1/3$ rules out a linear price deficit because the residual costs at most the target plus a constant if the average is cheaper. Divide the sum charge by $b$.

For simultaneous tests first average each separately to relative error $1/2$ and hence cosine at least $\sqrt3/2$. Apply the single-test result to their product with fixed integer multiplicities. After division by $b$ only the separate widths survive. Separation of the compact convex hull against the positive orthant gives a distribution for any finite list. Weak compactness gives one for all.

## Limits

CITED here for existence and compactness of the spectral systems and the full modular bound. The inequality caps overlap from above. Rank or low cost alone cannot certify high purity.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, useful to falsify compression proposals. Exhibit a required normalized diagonal overlap, then compare its square to the wire budget including the sum cost. Fail immediately if only the partition function is preserved, with no Frobenius overlap. A rank-two binary kernel can approach a product continuously.
- Matrix rigidity (2026-12-26) · ARGUED, open for simultaneous approximations by local networks. Charge each test before concatenating.
