---
name: A Lipschitz randomized projection onto moving points
does: Replace nearest-point ties by probability weights stable under changes in both the input and the target list.
use_when: A projection onto finitely many moving representatives must fix each representative and support pathwise coupling.
kind: comparison
field: Metric probability
status: proved
checked: CHECKED the two coupling cases by hand. The factor 18 was not optimized.
source: https://arxiv.org/pdf/2612.40044 §7.2, Lemmas 7.3–7.4, pp. 32–33
found: 2026-12-26
---

## Statement

PROVED. In a metric space with two labeled lists $A=(a_i)_{i=1}^M,B=(b_i)_{i=1}^M$, $M\ge1$, let $r=\min_i d(x,a_i)$. If $r=0$ take $K_A(x)=\delta_x$. Otherwise give point $a_i$ probability proportional to $(2r-d(x,a_i))_+$, combining repetitions. Then for the 1-Wasserstein distance,
$$W_1(K_A(x),K_B(y))\le18M\left(d(x,y)+\max_i d(a_i,b_i)\right).$$
For a finite deterministic sequence of lists and inputs, consecutive optimal couplings can be realized by one chain with these marginals. Sum the displayed costs.

## Why it works

CHECKED. Denote the parenthesis by $e$ and the second nearest radius by $s=\min_i d(y,b_i)$. Then $|s-r|\le e$. If either radius is at most $2e$, both are at most $3e$ and any two support points cost at most $2r+d(x,y)+2s\le11e$. Otherwise raw weights change by at most $3e$ each and their first sum is at least $r$. Normalizing costs at most $3Me/r$ in total variation. Match equal indices first at cost at most $e$. Residual mass moves at distance at most $4r+3e<11r/2$. The resulting bound is below $18Me$. Disintegrate each coupling at the earlier marginal to get the chain.

## Limits

This gives a probability kernel. A deterministic nearest point can jump across a tie. The factor grows with the list size, and the bound uses a matching of the two lists.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. Could stabilize a finite coarse holonomy codebook, but replacing the kernel by its most likely label destroys the estimate. Reject if $M$ must grow to resolve ultraviolet variation or if gauge covariance fails.
