---
name: Size-biased period reduction for reset protocols
does: Reduce a convex time-average optimization to one deterministic period or two periods under a rate cap.
use_when: Each independent cycle restarts the same trajectory and the observation time carries no age information.
kind: comparison
field: Renewal theory and quantum dynamics
status: proved
checked: Codex checked the inverse weighting and supplied an explicit decomposition into feasible pairs without compact cutoffs.
source: https://arxiv.org/pdf/2612.35658v2 pp. 1–3 Propositions 1–2 and Theorem 1, p. 6, supplement S6–S7
found: 2026-12-26
---

## Statement

PROVED. Let a bounded measurable trajectory $\rho(a)$ in a compact convex finite-dimensional state space restart independently at iid positive durations with law $F$, $0<m=\mathbb E T<\infty$. Use stationary sampling or long-run time averaging. Put $b(T)=T^{-1}\int_0^T\rho(a)\,da$. Then the average state is $\int b(T)\,\mu(dT)$, where $\mu(dT)=T F(dT)/m$. Conversely any probability $\mu$ with finite $h=\int T^{-1}d\mu$ is realized by $F(dT)=\mu(dT)/(hT)$. For continuous convex $\Phi$ the supremum of $\Phi$ of the average equals $\sup_T\Phi(b(T))$. Under $h\le c$, $c>0$, at most two periods suffice to approach the supremum. A nontrivial pair can be chosen to straddle $1/c$ and saturate the cap.

## Why it works

CITED renewal reward gives the first identity and Jensen gives the unconstrained bound. CHECKED direct cap proof. Push $\mu$ to rates $x=1/T$. For the parts $\mu_-,\mu_+$ below and above $c$, set $A=\int(c-x)d\mu_-$, $B=\int(y-c)d\mu_+$. Then $B\le A$. If $B=0$, all points are feasible. Otherwise mix pairs $x<c<y$ with outer measure $(y-x)d\mu_-(x)d\mu_+(y)/A$ and inner probabilities $(y-c,c-x)/(y-x)$. This reproduces all of $\mu_+$ and $(B/A)\mu_-$. The rest is feasible singletons including any mass at $c$. Jensen on this decomposition gives the supremum claim without endpoint assumptions.

## Limits

ARGUED. Convert time weights back to cycle probabilities before implementing. A fixed-period run starting at phase zero need not converge at deterministic late times. Nonconvex objectives, age-conditioned observation and outcome-dependent restart laws escape the reduction. No numerical optimum checked.

## Tried on

- Yang–Mills mass gap (2026-12-26). ARGUED, no direct use. A randomized slab length would require the target to be convex in a common mixture of states. The two log partition terms and length-dependent normalization do not provide this. Test the same mixture law on both volumes first.
