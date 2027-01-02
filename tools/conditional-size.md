---
name: Redistributing test size with a null contrast
does: Improve a repeated binary test using a side statistic whose expectation vanishes under every conditional null.
use_when: The final optimal power curve has a kink and the preceding data choose between its two slopes.
kind: comparison
field: Bell inequalities and hypothesis testing
status: proved
checked: Codex checked simulation of an arbitrary bit, local validity and the strict gain on a prefix
source: https://arxiv.org/pdf/2612.35536v1 Supplement §§S6, S16–S17, Theorem 5, PDF pp. 72, 82–83
found: 2026-12-26
---

## Statement

PROVED. Take two fair independent binary settings $i,j$ and signs $X,Y$, fresh settings each trial. Under the null, conditional on the past, the law is any mixture of deterministic pairs of response functions of the respective local settings. The alternative is iid from a known nonlocal quantum law. In particular the marginal of each response is independent of the other setting (no signalling). Relabel to make $XY=(-1)^{ij}$ a win of probability $p>q=3/4$. Among repeated independent applications of any one binary channel (ordered reports, private randomization), the optimal size-$\alpha$ test is the randomized upper tail of the win count. If the alternative is not uniform within each win/loss class and $0<\alpha\le1/2$ is non-dyadic, this equals the full-data optimum exactly when $\alpha\le q^n$.

## Why it works

PROVED using the §S6 decomposition $P=(1-\rho)L+\rho J$ into a saturating local law and a uniform perfect parity law, $\rho=(p-q)/(1-q)$. The uniform local facet mixture dominates $qJ$. Thus one-step power at size $t$ is $v(t)=(1-\rho)t+\rho\min(t/q,1)$. CHECKED. Orient any useful bit so its alternative success $u$ exceeds the maximum local one $r$ (inside the local interval it is useless). Simulate its pair of probabilities from wins and losses using $r+(1-q)(u-r)/(p-q)$ and $r-q(u-r)/(p-q)$. They are feasible by $u\le v(r)$. The simple binomial test is therefore optimal among bits and valid against memory by conditional domination.

For $\alpha\le q^n$, the local law $[q(1-\rho)L+\rho U]/p$ with $U$ the uniform facet mixture dominates $(q/p)P$. Randomize on all wins. Otherwise let the boundary be $k$ wins with rejection probability $0<\gamma<1$. After $k-1$ wins in $n-2$ draws the penultimate win or loss selects last-step sizes $q+(1-q)\gamma$ or $q\gamma$. Add $\epsilon h$ of the penultimate data to each without crossing $q$, with $E h=0$ for all fair no-signalling laws. Backward conditioning preserves size. Gain on the prefix is $\epsilon(\rho/q)E_P[h1_{\rm loss}]$. If every contrast vanished, setting indicators and no-signalling contrasts would force both conditional classes to be fair and no-signalling. Their parity relations around the four settings force zero sign means, hence isotropy.

## Limits

The kink argument needs interior randomization and a positive-probability prefix. It does not settle arbitrary dyadic levels. I used the one-trial decomposition as input.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No direct use. A zero unconditional expectation would not suffice to redistribute a bound after conditioning on a past slab.
