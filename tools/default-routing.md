---
name: First default in a tree of random selectors
does: Build a sparse periodic set hitting every translate and normalized dilation of a geometric sequence.
use_when: Nearby tests must preserve past decisions while acquiring fresh independent terminal bits.
kind: construction
field: Geometric measure theory
status: proved
checked: CHECKED by Codex for the conditional failure law, scale count and exceptional-set repair
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-geometric-case-of-the-Erdos-similarity-conjecture-October-5-2026/geometric-erdos-similarity.pdf §§2–5 and https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-dyadic-case-of-the-Erdos-similarity-conjecture-September-25-2026/paper.pdf §§3–5, in particular independent terminal tests and exceptional centers
found: 2026-12-22
---

## Statement

**PROVED** Given fixed $0<q,p<1$, there is an open 1-periodic $H$ of density at most $6p$ such that for every real $x$ and $t\in[1,2]$ some integer $n\ge1$ satisfies $x+tq^n\in H$. For any $0<\eta<1$ a compact subset of $[0,1]$ of measure $>1-\eta$ avoids all affine copies with either sign of nonzero dilation of this fixed sequence.

## Why it works

**PROVED** Choose $M\ge2$ with $\alpha=p(M-1)/2>2\log(1/q)$ and depth $d$ with $(1-2^{1-M})^d<p$. On the complete ordered $M$-ary tree give edges successive windows of indices in preorder, with gaps of $g$ unused indices. Start with $2q^{n_0}\le1/4$. Use a common length $r$ at each height at least as large as the gap plus the span of the child subtree (choose from leaves up). At endpoint $b$ use the periodic grid of $2^{\lceil\log_2(cq^{-b})\rceil}$ half-open cells, $c=4/(1-q)$. Choose $g$ so $4Kcq^{g+1}<p$ for $K$ edges. Outside that fraction of centers all later tests preserve earlier keys, by the length swept near predecessor boundaries.

At a node take the first of $M-1$ independent fair selector tables returning one at the current key, else take the last child. Each leaf uses independent Bernoulli-$p$ bits at its incoming resolution. Accept on a terminal one. Expose only the center entry of every selector. At the first default all preceding sibling tests have failed, so a translation belonging to sibling $i$'s window can reach that child on a fresh one.

**CHECKED** At fixed $t$ the separation within a window is at least $(1-q)q^b$, larger than a cell. Condition on all selectors next. Distinct children have distinct leaf tables and finer keys preserve distinct addresses within a leaf. Averaging the terminal failure probability over initial selectors gives $(1-p/2)^{(M-1)r}$. The local subtree ends within $2r$ indices of the window start. All grid crossings and intervening midpoints cost at most $4+2(M-1)r(1+2cq^{-2r})$ representatives, fixed before revealing fresh bits. Choose all lengths large enough that this times $e^{-\alpha r}$ is below $p$.

Enlarge accepted cells to an open set at cost $p$. Exceptional centers form a compact projection on the circle and have expected mass at most $3p$ including instability and no default. Choose one realization with total cost at most $5p$, cover the exceptional set openly for another $p$, and use the convergent tail there. For the compact complement remove both signs of $2^kH_k$ with $p_k=\eta4^{-|k|}/64$ for all integral $k$. The removed measure is at most $7\eta/16$.

## Limits

**ARGUED** One ratio at a time. The open repair can use indices beyond the designated windows. The construction gives no useful short search horizon. No independent verification of the historical priority claims.

## Tried on

- **ARGUED** Yang–Mills (2026-12-22), no direct use. Counting independent addresses fails for repeated observations of the same field without fresh randomness.
- **ARGUED** General Erdős similarity problem (2026-12-22), open transfer. Check whether a subsequence admits windows whose local crossing logarithm grows at most linearly in their length. For doubly exponential decay the indicated grid count already outgrows the trial exponent.
