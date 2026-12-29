---
name: Coprime phase descent with omitted coordinates
does: Protects a small-order phase from recursive minimization over independently chosen translations.
use_when: The accumulated phase gets a large denominator but differences of sibling options retain small orders.
kind: bound
field: Additive combinatorics
status: proved
checked: Codex checked the induction domain, geometric losses and final denominator bound
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Finite-Circle-Obstructions-Binary-Codes-and-Histogram-Embeddings-for-Edit-Distance-September-27-2026/paper.pdf §6, Small-order phases remain costly, with alternative in §3, Denominator resets
found: 2026-12-26
---

## Statement

**PROVED.** For a sufficiently large integer $m$, choose $m^2$ distinct primes $m^3<p_{\ell i}\le m^5$, indexed by $1\le\ell,i\le m$. Write $P_\ell=\prod_i p_{\ell i}$. On $\mathbb R/\mathbb Z$ let $\rho_0$ be distance to zero and
\[
\rho_\ell(z)=\min_{u_i\in p_{\ell i}^{-1}\mathbb Z/\mathbb Z}
 m^{-1}\sum_{i=1}^m \rho_{\ell-1}(z+\sum_j u_j-u_i).
\]
For $0\le\ell\le m$ and nonzero $z$ of order $q\le m^{10}$ coprime to $\prod_{a=1}^\ell P_a$,
$\rho_\ell(z)\ge F_\ell=m^{-\ell/4-100m^{3/4}}$.

## Why it works

Each cost is symmetric and subadditive by adding or negating minimizers. Induct on height. Assume a violation and at step $t$ let remaining height be $r=\ell-t$ and current cost below $2F_\ell$. In a minimizing row at most fraction $b_t=4m^{-(t+1)/4}$ of child costs reach $F_{r-1}/2$. Among the others, differing $u_i,u_j$ would give $\rho_{r-1}(u_i-u_j)<F_{r-1}$, impossible since that nonzero difference has order dividing $p_{ri}p_{rj}$ and is coprime to all lower levels. At least two remain, so they all vanish by coprimality.

Follow the common child phase $z_t+\sum u_i$. The cost grows by at most $(1-b_t)^{-1}$. **CHECKED** $\sum b_t\le4m^{-1/4}/(1-m^{-1/4})$, so the product is below two eventually and at most $5m^{3/4}$ fresh prime factors are used. The terminal phase remains nonzero by the original coprimality. Its order is at most $m^{10+25m^{3/4}}$, contradicting cost below $2F_\ell$. The induction applies to differences alone.

## Limits

**PROVED** alternative for a different recursion. At height $h$ use $h$ primes per level, all distinct in $[h^3,2h^3]$. Replace the average by a uniform one over $(i,b)$ with $0\le b<p_{\ell i}$, shifting by $\sum u_j+b u_i$. For the initial half-turn the resulting cost is at least $4^{-h}h^{-h/2-O(\sqrt h)-4h/100}$. With $s$ active groups one can descend to a prime reciprocal at factor $s/(4h)$ by averaging adjacent grid points. If $s<\sqrt h$ one can instead keep the common inactive phase at factor $1/4$. Reset on large support or overflow of $\lfloor h/100\rfloor$ denominator factors. Only $O(\sqrt h)$ small resets are possible by summing the disjoint support budgets. This proof requires complete residue lists.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED. No direct use seen. A continuous torus has arbitrarily small nonzero phases and SU(2) center twists supply no fresh coprime orders.
