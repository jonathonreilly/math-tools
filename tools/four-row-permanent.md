---
name: Stable four-row permanent bound with exact marginals
does: Obtain a tensorizable exponent below two for near-uniform permutations that keep every one-site marginal exactly uniform.
use_when: A four-line overlap is an expectation of nonnegative row functions driven by independent column permutations.
kind: bound
field: Functional inequalities and permutations
status: proved
checked: Recomputed the local quadratic form, tested necessity of the marginals and found the obstruction at the sharp uniform exponent (Codex, by hand)
source: OpenAI 238 [Theorem 1.1 and §§2–3](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-strict-four-row-permanent-inequality-and-permutation-moments-September-26-2026/main.pdf)
found: 2026-12-22
---

## Statement

PROVED. There exist $4/3<p_0<2,\ \epsilon>0$ such that if $\nu$ on $S_4$ is within TV $<\epsilon$ of uniform and $\nu(\pi(i)=j)=1/4$ for all $i,j$, then

$$
 E_\nu\prod_{i=1}^4 f_i(\pi(i))\le\prod_{i=1}^4\|f_i\|_{p_0}
$$

for nonnegative functions on four points with uniform probability norms. This tensorizes over independent permutations obeying the same bounds, allowing arbitrary nonnegative functions of each entire row string.

For two independent arrays of $m$ such columns producing row strings $X_i,Y_i$, and positive semidefinite stochastic matrices $U_i$ on the $s=4^m$ strings, this yields
$$
 E\prod_i U_i(X_i,Y_i)\le s^{-4}\prod_i(\operatorname{Tr}U_i)^{1-1/p_0}.
$$

## Why it works

CHECKED. Normalize means near constants and write $f_i=1+g_i$. Linear terms vanish. With $V=\sum\|g_i\|_2^2$, the uniform quadratic contribution is $(V-\|\sum g_i\|_2^2)/6$ by sampling distinct positions. A TV perturbation changes this by $O(\epsilon V)$, higher terms cost $O(\max\|g_i\|_\infty V)$, and the norm product contributes $(p-1)V/2$ to second order. Choose a fixed lower endpoint above $4/3$. Away from constants on the compact $L^2$-normalized set use the strict equality classification of Carlen–Lieb–Loss (CITED) and take $p_0$ near two. Iterating one column at a time proves tensorization. Interpolating entry sums $s$ and squared sums $\operatorname{Tr} U_i^2\le\operatorname{Tr}U_i$ gives the matrix bound.

## Limits

CHECKED. A first derivative at constants forces exact marginals. The identity indicator test forces $p\ge4\log4/\log24$ for uniform law. Even that endpoint fails for any positive mixture with the uniform law on the four cyclic shifts, since it increases the identity atom while keeping every marginal. The result gives no numerical radius. I did not reprove the cited equality classification.

## Tried on

- Yang–Mills (2026-12-22). ARGUED, open for a coarse four-label model only. Compute every single-label marginal before estimating errors. A small nonzero bias already kills the constant-one tensor product bound. Center symmetry alone need not give four uniform labels, and dependent columns would need a new comparison.
