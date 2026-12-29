---
name: Amplifying local collisions in almost complete digit sums
does: Forces spacing of digit differences from a global shortage of redundant representations.
use_when: A near-injective product sumset must cover a long interval with few exceptional points.
kind: counting
field: Additive combinatorics and graph labelling
status: proved
checked: CHECKED by Codex — verified the multiplicity charge for fixed outside digits and the absorption invariant.
source: https://hexagonmath.org/2612.09628v1 §2, loss lemma and interval induction
found: 2026-12-28
---

## Statement

PROVED. Take positive integers $k,c$, $r\ge1$, digits $D_i=\{0,a_i,a_i+b_i\}$ for positive integer pairs, $s_i=a_i+b_i$. Let $C=c+[0,k-1]_{\mathbb Z}+\sum_iD_i$, $S=c+k-1+\sum_i s_i$, $L=k3^r-|C|$. For $d\in\{a_i,b_i,s_i\}$, $L\ge(k-d)_+3^{r-1}$. With $e$ a difference on another digit, $L\ge(k-|d-e|)_+3^{r-2}$. If $S\ge k3^r+4$ and every integer from $k$ through $S$ lies in $C$ or the $3r$ differences, then $L\le3r+c-5$.

## Why it works

CHECKED. Choose two digit patterns differing by $d$ or $d-e$. In each fixed outside assignment their offset intervals overlap in the asserted length. Count the image separately in each fibre and add these upper bounds, so cross-fibre coincidences never invalidate the charge. For the upper bound at most $c-1$ positive integers through $S$ escape both lists since $[c,c+k-1]$ is covered. If $a_i,b_i\le k$, absorb that digit into an interval of length $k+s_i\le3k$. The removed exceptions lie below the new threshold and $S$ stays unchanged.

## Limits

One cannot sum different collision bounds without disjointness. The source uses finite searches for initial states and small stars. Their Lean replay was skipped.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED. No use seen. Wilson weights are neither uniform digit counts nor confined to a near-maximal discrete support.
