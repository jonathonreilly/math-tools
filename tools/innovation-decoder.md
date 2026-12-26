---
name: Equivariant inversion of Brownian observations
does: Sample a countable binary field from independent paths using a uniform bound on finite tilted covariance rows.
use_when: A law has consistent finite marginals and good response to arbitrary log fields but no preferred update order.
kind: construction
field: Probability and spanning forests
status: proved
checked: CHECKED by Codex via martingale brackets, the Picard majorant and a distant-pair counterexample to spatial decay.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-free-uniform-spanning-forest-is-a-factor-of-IID-September-25-2026/The-free-uniform-spanning-forest-is-a-factor-of-IID-September-25-2026.pdf — §§2–6, especially §4, sampling proposition (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/The-free-uniform-spanning-forest-is-a-factor-of-IID-September-25-2026/build/sections/decoder.tex#L1-L177)
found: 2026-12-26
---

## Statement

PROVED. Let $I$ be countable, $X\sim\nu$ on $\{0,1\}^I$ and $S_n(i)$ finite increasing exhaustions of $I$. Tilt $\nu$ by $\exp\sum_{j\in S}(y_j-t/2)X_j$, write $b_{i,S}(t,y)$ for the tilted mean and assume
$$
 \sum_{j\in S}|\operatorname{Cov}_{t,y,S}(X_i,X_j)|\le L<\infty
$$
uniformly in $i,S=S_n(i),t\ge0,y$. Take $b_i=\limsup_n b_{i,S_n(i)}$. Given independent standard Brownian paths $W_i$, solve
$$
 Z_i(t)=W_i(t)+\int_0^t b_i(s,Z(s))\,ds.
$$
The indicators of $\limsup_{k\to\infty}Z_i(k)/k>1/2$ have joint law $\nu$. This Borel rule commutes with any relabeling preserving the law and exhaustions. The paper needs just the corresponding sup-norm Lipschitz bound.

## Why it works

Differentiation gives the covariance row. The limsup preserves its Lipschitz consequence for fields at bounded distance. Iterate from $W$. Successive sup differences at $t$ are at most $L^kt^{k+1}/(k+1)!$, starting at $k=0$. Thus even unbounded input arrays have a unique causal inverse. On reference data $Y=tX+B$ the Brownian bridges give no further information beyond the observed endpoints. Bayes and increasing conditional expectations identify $b(t,Y)$ as the posterior mean at each fixed time.

CHECKED independently using Lévy's characterization. Subtracting the integrated posterior gives continuous martingales by bounded Fubini. Their finite joint brackets are $tI$ because finite variation leaves Brownian covariations unchanged. Uniqueness of the inverse recovers the full observation law, and $B_i(k)/k\to0$ on one countable intersection. The paper uses characteristic functions in place of brackets.

For finite weighted spanning trees, off-diagonal derivatives are negative squares from the reduced Laplacian and total size is fixed, so absolute rows sum to $2p_i(1-p_i)\le1/2$. Take the free limit with the tilt support fixed before exhausting by balls. For strongly Rayleigh marginals (generating polynomial zero-free when every imaginary part is positive), CITED stable symmetric homogenization adds dummy sites to make the count fixed. Dropping their nonpositive covariances gives the same upper bound.

## Limits

No finite coding radius or decay rate follows. CHECKED even independent pairs at arbitrarily large separations, with one fair occupied site per pair, satisfy the same tilted bound yet have covariance $-1/4$ across each pair at zero tilt. A shared fair bit at every site costs $|S|/4$. I did not replay the varying-graph measurability proof or the cited stability theorem.

## Tried on

- Yang–Mills (2026-12-26). CHECKED the continuous observation experiment uses compact heat noise on a boundary and the conditional mean of its plaquette force. This transfers the observation idea without assuming binary covariance control. A spatially unweighted row sum fails the distant-pair test above. The intermediate noise estimate remains open.
