---
name: Odd comparison with feasible fractional marginals
does: Turn an exchangeable triple into the exact fractional-cover share of an offline maximum.
use_when: An online action can be randomized and thinned, and observations can be permuted without changing their law.
kind: comparison
field: Probability and combinatorial optimization
status: proved
checked: CHECKED by swapping the first two draws and independently verifying the rare-event lower example.
source: https://arxiv.org/pdf/2612.39816v1 §§2, 4, Theorem 2.1, Lemma 4.1 and (1)–(4)
found: 2026-12-26
---

## Statement

PROVED. Let $\mathcal F,\mathcal G$ be downward-closed families on $[m]$, $m\ge1$, containing all singletons. Write $h_A(v)=\max_{S\in A}\sum_{i\in S}v_i$. Put
$$C=\max_{y\ge0,\ h_\mathcal F(y)\le1}(\mathbf1\cdot y+h_\mathcal G(y)).$$
For integrable jointly exchangeable $X,Y,Z\in\mathbb R^m$ take $s(d)$ to be a fixed tie-broken maximizing incidence vector for $\mathcal G$, $u(d)=s(d)-s(-d)$. Given $X,Y$, draw an $\mathcal F$-set $S$ with fresh randomness and inclusion vector $p=(\mathbf1+u(X-Y))/C$. Such a rule exists and
$$\mathbb E\sum_{i\in S}(Z_i-Y_i)=C^{-1}\mathbb E h_\mathcal G(Z-Y).$$
This constant is sharp even against a trader who knows an i.i.d. law, with free switching, no costs and positive benchmark expectation.

## Why it works

For each $T\in\mathcal G$ the LP dual defining a fractional $\mathcal F$-cover of demand $\mathbf1+1_T$ has value at most $C$. Normalize the cover by $C$, pad with empty sets and thin to $p$. CHECKED. The constant term has zero mean. Swap $X,Y$ and average to replace $u(X-Y)\cdot(Z-Y)$ by $u(X-Y)\cdot(X-Y)/2$. This is half the sum of both directed maxima. Exchangeability finishes.

For optimal $y$, $h_\mathcal F(y)=1$. Give $-y$ and each nonzero $y_i e_i$ probability $\delta$ apiece, otherwise draw zero. The mean vanishes. The best one-step online gain is $\delta$, whereas transitions from $-y$ to zero and zero to a positive atom alone yield at least $\delta\,\Pr(0) C$. Send $\delta$ down to zero.

## Limits

Pairwise equality in law of individual draws does not justify the swap. The unknown-law first interval needs separate treatment. I did not check the deterministic variants.

## Tried on

- Yang–Mills mass gap (2026-12-26) — ARGUED. Three independent replicas admit swaps. Three successive transfer slices generally do not. For a centered stationary scalar mode with lag covariances $c\rho^j$, the swap would require $c\rho=c\rho^2$, failing for $c>0$ and $0<\rho<1$. Independent replicas alone give no decay.
