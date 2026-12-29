---
name: Deficit sharing for double domination
does: Lift a finite one-factor charging table to a double-domination bound on every Cartesian product.
use_when: Locally uncovered rows must receive supply and isolated residual demands can be paired.
kind: local-to-global
field: Graph domination
status: proved
checked: Codex checked disjoint billing, the isolated case and the singleton specialization.
source: https://hexagonmath.org/2612.07586v1 §2, server scheme theorem and column potential corollary
found: 2026-12-28
---

## Statement

PROVED — In a finite nonempty simple graph write $N(u),N[u]$ for open and closed neighborhoods, $\gamma$ for ordinary domination number and $\gamma_{\{2\}}$ for the minimum total of labels $0,1,2$ giving closed-neighborhood sums at least two everywhere. On $H$ a row $t$ is any such labeling without the constraints. Let $D_t=\{h:t(h)=0,t(N(h))\ge2\}$, $d_t(u)=(2-t(N[u]))_+$, where set arguments mean sums.

Give nonempty subsets $S$ weights $\mu_S\ge0$. For each $S\subseteq D_t$ in this list distribute one unit as $o_{tS}$ and $\sigma_{tSu}$ over self and sites with $d_t(u)>0$, all shares nonnegative. A row $c$ pays $L(c,S)=1$ if its support hits $S$. Otherwise pay the maximum of
$$\tfrac12(1+o_{cS})\quad\text{if }S\subseteq D_c,\qquad
\tfrac12\sum_{u:d_t(u)>0}\sigma_{tSu}\min(1,c(u)/d_t(u))\quad(S\subseteq D_t)$$
over all eligible choices, including zero. If $\sum_S\mu_S L(c,S)\le\sum c$ for every $c$, then for every finite simple $G$,
$$\gamma_{\{2\}}(G\square H)\ge\gamma(G)\sum_S\mu_S.$$
Singleton weights $y_h$ suffice whenever $y\ge0$, $y(N[h])\le2$ and $y_h+y(N(h))/4\le1$ for every $h$.

## Why it works

CHECKED — Fix $S$. Buy rows hitting it and remove their closed neighborhoods. Residual rows have $S\subseteq D_t$. CITED — Ore gives half-cost domination of the nonisolated residual part. Pair residual isolates whenever they share a neighbor, buying that neighbor. Remaining isolates have disjoint neighbor sets outside both purchased hit rows and the residual. Split each extra half-unit by the shares, charging suppliers proportionally to actual supply, at least the indicated deficit. No supplier serves two such rows. A globally isolated row has no deficit, forcing full self-payment.

PROVED — For a doubly covered zero $h$, designate two neighboring units. Send each half-share at an isolated one to its deficit, retaining others. CHECKED — Per adjacent occupied site outside the hit case this costs at most $1/4,1/2,1$ for isolated ones, other ones and twos respectively. After summing, the only possible excess is half the mass of nonisolated ones minus at least half the mass counted along occupied adjacencies. Each such one occurs at least once.

## Limits

The singleton conditions are both needed. With only the closed cap an isolated vertex can carry two. With only the other condition the complete graph on four vertices permits total $16/7>2$. The all-regular corollary uses additional computational bounds in §5, not replayed here.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. No quantitative use seen. Disjoint residual demands are promising only if their suppliers have positive conserved capacity. Signed surface amplitudes need not have it.
- Vizing's conjecture — Untested for ordinary product domination. The extra half-charge uses a deficit at an occupied singleton, which disappears under single coverage. This blocks direct transfer.
