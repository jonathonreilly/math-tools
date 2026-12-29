---
name: Threshold brackets from terminal extremes and a convex chord
does: Bounds an undiscounted stopping boundary from both sides by finite horizons and a computable value width.
use_when: A free reset and a positive observation cost coexist, and additive error bars erase exact contact with the reward.
kind: computation-to-proof
field: Optimal stopping
status: proved
checked: CHECKED by Codex the exhaustion estimate and contact chord. No floating point threshold treated as proof.
source: https://arxiv.org/pdf/2612.41060v1 §4.4 Proposition 1, (19)–(21), pp. 31–34
found: 2026-12-26
---

## Statement

**PROVED** (polynomial bound). For $0<\alpha<1$, $R>0$, take a binary candidate of good posterior $p$ with conditionally independent observations having distinct densities $f,g$ under a common measure. Its update $Y_p$ is $pf/(pf+(1-p)g)$ under that mixture. Pay one per observation, redeem $Rp$ on stopping, or discard for a fresh independent prior $\alpha$ at no cost, without recall. Let $V$ be the optimal infinite-horizon value and $p_*$ its first contact with $Rp$. Put
$$T w(p)=\max\{Rp,R\alpha,\mathbb E w(Y_p)-1,\mathbb E w(Y_\alpha)-1\},\quad
V_n=T^n(R\max\{p,\alpha\}),\quad U_n=T^n R.$$
Then $V_n\uparrow V$, $U_n\downarrow V$ and $e_n=\|U_n-V_n\|_\infty\le R^2(1-\alpha)^2/n$ for $n\ge1$. First contact points $p_n,q_n$ for $V_n,U_n$ satisfy $p_n\uparrow p_*$, $q_n\downarrow p_*$ and
$$q_n-p_*\le\max(1-p_*,1/R)e_{n-1}.$$

## Why it works

**CHECKED.** A restart must redeem or sample at the same remaining horizon. Including $w(\alpha)$ as a cost-free one-step action would strand the ceiling at $R$. Monotonicity and $TV=V$ bracket the value. Use the maximizing upper policy in the lower problem. Only exhaustion at sample $n$ costs a difference, at most $R(1-\alpha)$. The expected number of paid samples is at most $R-R\alpha$ by guaranteed immediate reward. Apply Markov's inequality.

Each fixed observation-history rule has affine payoff in the initial probability. Hence the first-sample continuation advantage over $Rp$ is convex, nonpositive at $p_*$ and $-1$ at one. Its chord above $p_*$ is at most $-(p-p_*)/(1-p_*)$. The restart advantage is at most $-R(p-p_*)$. Both upper branches have error at most $e_{n-1}$, giving the bound. Convexity and contact at one make contact sets intervals. Uniform convergence excludes persistent premature lower contact.

## Limits

The scalar Bellman reduction is used here. A certified computation still needs rigorous expectation and supremum bounds. I did not audit the sharper geometric rate or interval implementation.

## Tried on

- ARGUED · Yang–Mills (2026-12-26) — No direct use. A Wilson scale change has no demonstrated strictly positive sampling cost with free replacement and convex stopping reward.
