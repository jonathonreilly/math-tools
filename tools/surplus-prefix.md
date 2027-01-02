---
name: Protecting a choice by minimizing the surplus maximum
does: Produce a partition from which any one bundle can be removed while retaining individual acceptance certificates for all remaining agents.
use_when: Recutting an ordered prefix preserves old labels outside it and a fourth party chooses last.
kind: construction
field: Fair division
status: proved
checked: CHECKED by hand here, the strict tie argument and survival of the chosen set
source: https://arxiv.org/pdf/2612.36385 pp. 3–4 and 6–9, Lemmas 1–2
found: 2026-12-27
---

## Statement

PROVED. Let $a,b,c\ge1$, $n=a+b+c+1$, with $a,b,c$ agents sharing respectively three nonnegative additive valuations on a finite set of goods. Bundles may be empty (keep slots distinct). Type $i$ accepts $S$ if the complement admits one partition into $n-1$ parts $T_j$ with
$$v_i(S)\ge\max_{U\sqcup V=S\cup T_j}\min(v_i(U),v_i(V))$$
for every $j$. There exists an $n$-partition such that after deleting **any** slot the remaining goods can be repartitioned into accepted bundles for the $n-1$ agents, with acceptance still relative to the original goods and $n$. A last agent can take her favorite.

## Why it works

CITED and reproved in Lemma 1. In a type's descending order, repartition the top $k$ bundles by maximizing the increasing vector of values lexicographically. Label all replacements with that type. Their minimum dominates the untouched values, and a violating pair within the prefix would improve the vector. Old certificates outside remain valid.

PROVED. Among accepted label counts $(a,b+s,c+1-s)$ and $(a+s,b,c+1-s)$, $1\le s\le c+1$, minimize the largest C-value on the surplus type. Start with all B and recut the first $a$ by A to see feasibility. Rename so B has the surplus at the minimum $\lambda$. Every A-surplus alternative in this family thus has some A worth at least $\lambda$ to C.

CHECKED. If $s>1$, A recuts through the $(s-1)$st B, giving $(a+t,b+1,c-t)$ with $1\le t\le c$. In C's order prefer A to B on ties. If B comes first among those two labels, recutting through it would leave all A strictly below $\lambda$ in an A-surplus alternative. Thus C can take one A at a time until $t=0$. Call this partition $P_1$ (already attained for $s=1$). A now recuts through one B. If $k$ C were consumed, the counts are $(a+k+1,b,c-k)$. The same threshold lets C reclaim $k$ A, giving $P_2$, then one more, giving $P_3$. In $P_3$ every B survived from $P_1$ and every A from $P_2$. Delete a selected B in $P_1$, A in $P_2$, or C in $P_3$.

## Limits

The fallback allocation depends on the choice. Joint satisfaction against the actual other bundles is stronger. No efficient leximin oracle is supplied. I did not check the extensions beyond additivity.

## Tried on

- Yang–Mills (2026-12-27) — ARGUED, no application seen. Repartitioning exteriors generally changes conditional weights.
- General epistemic pairwise maximin share existence (2026-12-27) — ARGUED, open. For four incumbent types try two ordered thresholds. A recut that consumes the first protected label while repairing the second would defeat that extension.
