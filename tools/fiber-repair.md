---
name: Repairing dependent marginals over a common partition
does: Replace approximate image laws by exact uniform marginals while keeping a coupled full law nearby.
use_when: Each view determines the base and all combinations of views over the same base are feasible.
kind: construction
field: Couplings and representation theory
status: proved
checked: Improved the TV cost by completing a common trim and verified the dependent twirl (Codex, by hand)
source: OpenAI 238 [§16, half-deck repair and dependent subgroup averaging](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Random-coordinate-frames-and-partial-permutation-laws-September-26-2026/main.pdf)
found: 2026-12-22
---

## Statement

PROVED. For a random permutation on two ordered halves of size $s$, let $\epsilon_i$ be the TV errors of the ordered images against uniform injections and $\delta$ the TV error of the induced ordered partition. The paper constructs a new permutation law with both injections uniform within TV cost $\epsilon_1+\epsilon_2+3\delta$ on the full law.

CHECKED stronger form. On a finite disjoint union of products $\bigsqcup_b\prod_{i=1}^k X_i(b)$, let the $i$-th target on $(b,x_i)$ be $\nu_i$, all with common base marginal $u$. For any joint law $\mu$ with marginals $\mu_i$ there is a joint law with those exact targets at TV distance at most $\min(1,\sum_i d_{\rm TV}(\mu_i,\nu_i))$. For two halves either injection determines both image sets, so the cost is at most $\epsilon_1+\epsilon_2$.

## Why it works

PROVED. The paper couples each conditional law, then changes the base weights. CHECKED alternative. Retain the mass of each joint atom times $\min(1,\min_i\nu_i(b,x_i)/\mu_i(b,x_i))$, ignoring null atoms. Each marginal fits beneath its target. The total loss is bounded by the sum of marginal excesses. At fixed $b$ all marginal deficits have the same mass $d_b=u(b)-\mu_{\rm retained}(b)$. For $d_b>0$ fill with their product divided by $d_b^{k-1}$. This is the completion step beyond the library's common trimming lemma.

PROVED use. Given the base, identify both bijections with $h_i$ uniform marginally on finite groups. For irreducibles $\rho_i$ and fixed positive contractions $X_i$, put $Y_i=\rho_i(h_i)X_i\rho_i(h_i)^*$. Even for dependent $h_i$,

$$
 \mathbb E[Y_1\otimes Y_2\mid b]\preceq
 \min_i\frac{\operatorname{Tr}X_i}{\dim\rho_i}\,I.
$$

Bound the other factor by identity before averaging by Schur's lemma.

## Limits

CHECKED. Perfectly correlated equal rotations of the same projection need not yield the product of the two normalized traces. A forbidden diagonal in a fiber can prevent the product completion. I did not verify the later character summation.

## Tried on

- Yang–Mills (2026-12-22). ARGUED, open and worth testing. With two reflected half-slabs, condition on all shared boundary values and check whether the remaining gauge-invariant configurations fill a product. A hidden common flux constraint may forbid the completion. Even if feasible, replacing a measure in TV needs a bounded normalized test or tail estimate.
