---
name: Recovering simultaneous bounds from extremal signs
does: Find a point satisfying every surviving signed-coordinate hypothesis with logarithmically many sign queries.
use_when: The largest violations have reliable signs even when all other feedback can be adversarial.
kind: local-to-global
field: Optimization
status: proved
checked: Codex checked the finite-pool proof, tie rule, child test and contraction slack.
source: "[Market and amplification](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Strongly-polynomial-linear-programming-November-24-2026/build/prices.tex#L10-L147) · [Contraction oracle](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Strongly-polynomial-linear-programming-November-24-2026/build/contractions.tex#L54-L110)"
found: 2026-12-26
---

## Statement

PROVED. Fix $M\ge1$ hypotheses. Each has a finite nonempty set of signed coordinates $s=(i,h)$ with $h=\pm1$, real demands $a_s$ and surpluses $d_s(y)=a_s-hy_i$ for $y\in\mathbb R^N$. A response $z\in\{\pm1\}^N$ at $y$ is consistent with a hypothesis if $hz_i=1$ for **every** slot maximizing its surplus whenever the maximum is nonnegative. For $0<\eta<1$, any odd number of rounds $>2\log_{1+\eta}M$ suffices to return a point with all surpluses $\le0$ for every hypothesis consistent throughout.

## Why it works

CHECKED. Start weights at one. Minimize $\sum_e w_e \max(0,\max_s d_{es}(y))$ by a linear program. Query at the minimizer. For each expert let $g_e$ be the smallest signed response among options tied for this maximum, giving the outside option zero payoff. The one-sided derivative in direction $z$ is $-\sum w_e g_e\ge0$. Multiply weights by $1+\eta g_e$. Total weight never grows. A surviving expert gains a factor $1+\eta$ on every violation and never loses. Its demands hold in a strict majority of rounds, sufficient for their coordinatewise median.

PROVED amplification. If a child at $x$ attains $\max d_s(x)\le t$, $t\ge0$, then $\operatorname{sign}(x_i-y_i)$, ties broken by the response at $x$, is correct for **all** slots with $d_s(y)\ge t$. Equality forces a maximizing tie at $x$.

## Limits

This directly bounds queries. The pool can be exponential. The paper uses recursive quantile thresholds, small sampled sets and grouped bets for polynomial implementation. I did not check that accounting or its LP calibration. Arbitrary ties at maximum surplus zero can invalidate consistency.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, untested for finite boxes of proposed coefficient bounds. Require a uniform correct sign at every largest scaled violation. A map contracting by $1-\gamma$ in max norm moves each worst coordinate toward its fixed point by at least $\gamma$ times that error. Test a flat abelian mode first. If $\gamma$ vanishes there or shrinks with cutoff, the oracle needs new Wilson-specific control. Fast search alone supplies no physical contraction.
- Simple stochastic games (2026-12-26) · ARGUED, useful for discounted values. Test whether the oracle and reconstruction stay strongly polynomial as the discount approaches one.
