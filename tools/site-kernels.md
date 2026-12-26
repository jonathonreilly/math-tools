---
name: From thin overlap intervals to independent site laws
does: Replace a shared draw by separate conditional kernels with an error that survives changes of the global path law.
use_when: Pair inner products concentrate in support and one must later reweight the common randomness.
kind: local-to-global
field: Hierarchical probability and spin glasses
status: proved
checked: CHECKED by Codex on the support argument, the Wasserstein net, the one-block cost and exact change of law. The construction producing all the intervals was not independently verified.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Computing-the-Random-3-SAT-Threshold-September-27-2026/article.pdf §5.4 path posterior, §7.7 closed supports and new block, §§8.1 and 8.3 finite tests and collapse
found: 2026-12-22
---

## Statement

PROVED mechanism, stated for one block. Fix the global past. Given a global continuation $g$ and a site ancestor $u$ uniform on a finite-dimensional unit cube, the next site type has law $\nu_{g,u}$ on a compact metric space $K$ of diameter at most 1. Use measurable kernels and $S_u=E_g\nu_{g,u}$. Use a finite uniform $\epsilon/4$-net $\Phi$ of $[0,1]$-valued 1-Lipschitz functions. For each $\phi\in\Phi$ let $A_g(u)=\nu_{g,u}(\phi)$. Suppose for independent global draws $g,g'$ the inner product
$$\int A_g(u) A_{g'}(u)\,du$$
lies almost surely in a fixed closed interval of length $\gamma$ for that test. If $|\Phi|\sqrt{2\gamma}\le\epsilon/2$, then for almost every $g$
$$\int W_1(\nu_{g,u},S_u)\,du\le\epsilon.$$
Here $W_1$ is the optimal mean metric cost. This last bound persists under any absolutely continuous change of global law with the recorded $S$ kept fixed.

CHECKED single-step cost. For $q$ independent uniform ancestors, conditional on them and $g$ generate the $q$ sites independently. Replace each law by $S_{u_i}$. For $|F|\le C$ on the $q$ types with Lipschitz constant $L$ for the sum metric, the mean over ancestors of the absolute change in $t^{-1}\log E_{g,\text{sites}} e^{tF}$ is at most $e^{2tC}Lq\epsilon$ for $0<t\le1$. This also holds for changed global laws independent of these ancestors as above.

## Why it works

CHECKED. The law of $A_g$ lives in a separable $L^2$. Every pair of support points obeys the closed constraint by continuity and the product support property. This includes the diagonal even for a diffuse law. The squared distance of any two is thus at most $2\gamma$. Compare with the barycenter and integrate in $u$ by Cauchy–Schwarz. Kantorovich–Rubinstein duality permits shifting tests by their minimum. Approximation costs $\epsilon/2$ for two measures, then bound the maximum of finitely many absolute errors by their sum. Product couplings, $\operatorname{Lip}(\exp(t\cdot))\le t e^{tC}$ on the range and the log derivative at most $e^{tC}$ give the cost.

PROVED use. In a nested transform $\mathcal T$ as in [nested-tilts](nested-tilts.md), evaluate an old loss $Y$ backwards to $Y_j$. Then $\mathcal T(Y+X)-\mathcal T(Y)$ is exactly the same recursion applied to $X$ with conditional factors $e^{t_j(Y_j-Y_{j-1})}$ multiplying each original kernel. Divide numerator by denominator at each step. Unused sites retain fresh uniforms if the old loss ignores them. This is why a support bound for almost every global path is valuable.

## Limits

Small *probability* of a bad inner product does not suffice. Reweighting can select a rare bad path. For the paper's vector of $J_f$ tests a scalar cut of width $\rho$ costs up to $\gamma=J_f\rho$ per coordinate. Fine nets can be enormous and iterated log averages can amplify block errors. A single-step estimate cannot be multiplied across arbitrarily many levels for free.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED · Open. Condition slab boundary patches on retained gauge-invariant data and test conditional laws of a bounded loop in each patch. Kill the proposal if two supported exterior fields give separated test means on a positive fraction of ancestors. At finite Wilson coupling full support makes a direct thin-interval assertion especially demanding. A limiting conditional construction would have to preserve the likelihood cost of the exceptional fields.
