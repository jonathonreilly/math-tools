---
name: Random patch extension of domination weights
does: Certify a global target packing from local cover probabilities and residual feasibility.
use_when: The boundary of a deletable patch must satisfy two different neighborhood budgets.
kind: local-to-global
field: Graph discharging
status: proved
checked: Codex checked the three event split and the outside-vertex constraints.
source: https://hexagonmath.org/2612.07587v1 §3.1, target-set reduction and coincidence merging
found: 2026-12-28
---

## Statement

PROVED — For a finite simple graph $H$ and targets $T$ seek nonnegative $y$ supported on $T$, total at least the minimum size $\gamma_H(T)$ of a set dominating $T$, with $y(N[v])\le2$ and $4y_v+y(N(v))\le4$ everywhere. Assume existence for every target set in $K=H-R$, $R\ne\varnothing$. Let $Q$ be the outside neighbors of $R$. Let random $B\subseteq R\cup Q$ always dominate $T\cap R$. Put $P_p=\Pr(p\in B)$ and $Y_p=\Pr(p\notin B,\ B\cap R\cap N(p)=\varnothing)$ for $p\in Q$.
It suffices to find $z\ge0$ supported on $T\cap R$ with
$$\sum z\ge\mathbb E|B|,\quad z(N(p)\cap R)\le2P_p\ (p\in Q),$$
$$z(N_R[v])+L_v\le2,\quad4z_v+z(N_R(v))+L_v\le4\ (v\in R),\qquad L_v=\sum_{p\in Q\cap N(v)}Y_p.$$
Here $N_R$ uses the induced graph on $R$.

## Why it works

CHECKED — On $K$ average the inductive vectors for $(T\setminus R)\setminus N[B]$. Their mass is at least $\gamma_H(T)-\mathbb E|B|$. If $p$ is selected, the whole closed star in $K$ has zero load. If hit from $R$ but unselected, its own load vanishes and its open sum is at most two. Otherwise use the original constraints. Thus the closed cap at $p$ is at most $2(1-P_p)+2P_p$ and the other left side at most $4Y_p+2(1-P_p-Y_p)+2P_p=2+2Y_p$. The outside load seen inside is at most $L_v$.

## Limits

Coincident outside neighbors cannot simply be counted as independent. PROVED — In the one-outside-neighbor case one can merge possible identifications when their selection probabilities sum to at most one. Include the union of required selection events, then fill up to the sum first on their common unhit event to minimize the residual exposure. I did not replay the planar configuration certificates.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. No direct use. In a block comparison one would first need replacement measures satisfying the residual hypotheses under every possible outside identification.
- Brešar–Henning–Klavžar product question — Open beyond the paper's cases. Combine with the singleton bound in [deficit sharing](deficit-servers.md). A cheap obstruction is a shared outside site demanding selection probability above one.
