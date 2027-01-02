---
name: Forest lcm for simultaneous congruences
does: Computes a joint coincidence probability and the full distribution of covered volume.
use_when: Independently chosen congruence classes have many overlapping compatibility constraints.
kind: counting
field: Arithmetic combinatorics
status: proved
checked: Codex checked the digit ranks and that a different forest may be needed at each prime.
source: https://github.com/jrusakie/erdos-278/blob/b1e5f295b2edd01eaf8421de78656d57e7e7c606/278.pdf pp. 1–3, Lemma 2 and Theorem 1
found: 2026-12-26
---

## Statement

**PROVED** Choose independent uniform residues \(a_i\bmod n_i\) for positive integers \(n_i\), repetitions allowed. For an edge family \(H\), let \(g_{ij}=\gcd(n_i,n_j)\). Then
\[
 \Pr(a_i\equiv a_j\bmod g_{ij}\text{ for all }ij\in H)
 =1/D(H),\quad D(H)=\mathop{\rm lcm}_{F\subset H,\ F\ {\rm forest}}\prod_{ij\in F}g_{ij},
\]
including \(H\) itself when acyclic and the empty product. If \(L=\mathop{\rm lcm}_i n_i\), put \(c_S=(-1)^{|S|+1}L/\mathop{\rm lcm}_{i\in S}n_i\) for nonempty index sets \(S\). For the number \(Y\) of sites covered per period,
\[
 \mathbb E X^Y=\sum_{\mathcal F}\frac{\prod_{S\in\mathcal F}(X^{c_S}-1)}
 {D(\bigcup_{S\in\mathcal F}\binom S2)} ,
\]
over all families of nonempty subsets.

## Why it works

**CHECKED** At digit \(t\) of prime \(p\), retain edges whose gcd is divisible by \(p^t\). A component of size \(s\) costs \(p^{-(s-1)}\). Summing ranks over levels gives the largest valuation of a forest product, because decreasing valuation order with cycle rejection spans at every threshold. Take an lcm to optimize separately at each prime. Generalized CRT makes a multiple intersection equivalent to all its pairs meeting. Expand the product of the corresponding indicator factors for \(X^Y\).

## Limits

This is an exact, potentially enormous expansion. Negative exponents cancel only after summing. I did not verify the complexity or extremal counting lower bounds.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED no direct use. Products of noncommuting links around loops are not independent digit equalities.
