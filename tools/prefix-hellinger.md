---
name: Two-prefix Hellinger comparison by triangular divergence
does: Charge a global affinity deficit to bounded local comparisons averaged only over actual prefixes.
use_when: Worst conditional likelihood ratios or mutual information can be arbitrarily large.
kind: bound
field: Information theory
status: proved
checked: Scan author checked tangent inequalities, swap bound and exceptional budget
source: [one-sided chain inequality, Wu's notes after Jayram, Theorem 1](https://www.stat.yale.edu/~yw562/teaching/SDS677/chainrule-H2.pdf#page=2) [Lemma F.2](https://openreview.net/pdf?id=sks7x4I8Bh#page=28) [2026-12-20 L84–126](https://github.com/jonathonreilly/qubit-lattice-axiom-framework/blob/claude/ym4d-hard-route/.claude/science/physics-loops/ym4d-hard-route-20261030/library/prior/arxiv-scan-2026-12-20-astra63.md#L84-L126)
found: 2026-12-20
---

## Statement

For positive joint densities of finite lists $X,Y$ put $d(P,Q)=1-\int\sqrt{dP\,dQ}$. At $H=(X_{<i},Y_{<j})$ let $P_{ij}$ be the pair law and $Q_{ij}$ its product of marginals. Let $s_{ij}$ be information in nats about a fair bit deciding whether to swap the two partners in two independent draws at that same $H$. Then $d(P_{XY},P_XP_Y)\le(25/4)\sum E_H d(P_{ij},Q_{ij})\le(25/(4\log2))\sum E_H s_{ij}$.

## Why it works

Set $G(t)=(\sqrt t-1)^2,F_a(t)=(t-1)^2/(a+t)$. For prefix ratio $x$ and conditional ratio $y$ the tangent remainder for $F_a(xy)$ at $x$ is $(1+a)^2x^2(y-1)^2/((x+a)^2(xy+a))$. Bound successively by $4xF_4(y)$ at $a=1$ and $(25/16)xG(y)$ at $a=4$. Use $G\le F_1$, expose $X$ given $Y$, then $Y$ given each next $X_i$. The factor $x$ changes the prefix law. Pairing affinity averages squared row affinities and binary information dominates its deficit times $\log2$.

## Limits

Different prefixes invalidate the swap experiment. For excess $t=dP/dQ-1$ charge $t^2/2$ on a good set and $(P+Q)/2$ mass on its complement.

## Tried on

- Yang–Mills mass gap (2026-12-20): Open. $1-e^{-h/4}$ is at most the full opposite-slice deficit. On 64 cube pairs mean $s\le1/250000$ suffices, as do mean good squared excess $10^{-5}$ and bad mass $10^{-6}$. Classification advantage $\eta$ forces $s\ge2\eta^2$.
