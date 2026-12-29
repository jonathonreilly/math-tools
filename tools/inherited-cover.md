---
name: Symmetric packing budgets and inherited clique covers
does: Turn a global dual bound into a necessary local gain and update its search certificate below a branch.
use_when: A nearly optimal packing must saturate one of two disjoint symmetric regions.
kind: computation-to-proof
field: Deletion codes and set packing
status: proved
checked: CHECKED by Codex by summing charges and deriving the residual slack by subtraction
source: https://doi.org/10.5281/zenodo.25649902 §3.2 Proposition 6 pp. 6–7 and §5.2 Lemma 9 pp. 13–14
found: 2026-12-26
---

## Statement

PROVED. Finite items w use sets \(D_w\subseteq Y\). A packing X uses disjoint sets and satisfies \(|X\cap K_i|\le h_i\). For nonnegative point and constraint prices \(p_y,a_i\), \(S>0\), set \(c_w=p(D_w)+\sum_{i:w\in K_i}a_i,\ q_w=(c_w-S)_+,\ d_w=(S-c_w)_+\), with p additive. An involution on items and points preserves incidence, feasibility, p and q. Choose a point set \(U\subseteq Y\) and an item set L. Each is disjoint from its image, and every item touching U belongs to L. For \(|X|=m\), put
\(B=p(Y)+\sum h_i a_i+\sum_{\rm all\ items}d_w-mS\).
In one orientation, \(P=X\cap L\) has
\[
 p(U\setminus D(P))+\sum_{P}q_w\le B/2,\qquad
 \sum_{P}(p(U\cap D_w)-q_w)_+\ge p(U)-B/2
\]
where \(D(P)=\bigcup_{w\in P}D_w\).

For gain target b on remaining items R, use cliques of mutually incompatible items with nonnegative prices. Let \(t_i\ge g_i\) be the total price containing item i, covering its gain. Suppose prices of cliques meeting R total at most \(b+s\). Taking i reduces target to \(b-g_i\). Subtract from slack s the amount \(t_i-g_i\) plus prices of any distinct additional cliques formerly meeting R and now empty. On omission subtract only emptied prices. Prune for strictly negative slack.

## Why it works

CHECKED. The total charge plus unspent point price is at most the total price budget. Substitution gives uncovered price plus selected surplus at most B. Add the two regional costs before taking the cheaper orientation. For descendants every clique containing the chosen item disappears, and every surviving item retains all its covering prices. It suffices to exhibit enough lost rows once.

## Limits

Charge all rounding deficits, including those outside the chosen region. Equality cannot prune. CITED the paper's large Lean census, not replayed.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct use. Disjoint additive packing charges do not describe signed representation amplitudes.
- Single-deletion packing numbers (2026-12-26) — ARGUED, untested at larger lengths. First check whether the rounded B leaves a positive gain target.
