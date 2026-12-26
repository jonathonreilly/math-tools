---
name: Ancestral incidence tests for clique avoidance
does: Build a four-clique-free graph from local incidence graphs while retaining fresh random choices at later splits.
use_when: A recursive construction forbids balanced clique splits but still admits a chain of singleton splits.
kind: construction
field: Ramsey theory
status: proved
checked: Codex checked both possible clique splittings and the one-step weight reduction.
source: https://hexagonmath.org/2612.08221v1 §2, construction and split lemma
found: 2026-12-26
---

## Statement

PROVED. Put vertices at leaves of a rooted binary tree (several per leaf allowed). At each split label each vertex below its left child by a point and each below its right child by a line of a finite projective plane. Give each vertex any subset of the neighbours of its label as marks. For a pair in one child with distinct labels call it a hit if both mark the unique common neighbour. A pair is adjacent only at its first separating split, and there iff each marks the other's label, at all earlier levels its labels differ, and at most one earlier level was a hit. Put no edges within leaves. The graph is $K_4$-free.

## Why it works

CHECKED. Two against two at the first split would require two different lines through two different points. In a one against three split the singleton gives a hit to every pair in the triple. At the next separation the remaining pair gets a second hit, so it cannot be adjacent.

PROVED. For the quantitative split test take large integer $q$, $n=\lfloor q^3\log q\rfloor$, balanced splits down to $h=\lceil3\log_2 q\rceil$, plane order $Q=2^{\lfloor\log_2 q-l/10\rfloor}$ at depth $l<h$, independent uniform labels and independent incident marks of probability $\rho=10^{-6}/(l+1)^2$. For fixed opposite subsets of sizes $u,v$ between $Cq2^{-l/20}\log q$ and $q^{1.1}$ with $C$ sufficiently large, given ancestors allowing at least half their pairs, the no-edge probability is at most $q^{-\min(u,v)/100}$. For each right vertex track the sum of $(1-\rho)^{k_\ell}$ over lines, counting distinct exposed available point labels marking each line. CHECKED. Dividing by the line count gives its avoidance probability. A fresh point marking lines of total weight at least $\rho W/(4Q)$ removes at least $\rho^2 W/(4Q)$ from total $W$.

## Limits

ARGUED. Independence across vertices with equal labels matters. The deterministic rule alone gives no independence-number guarantee. I did not check all simultaneous availability and large-set estimates.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED — no direct use. The exclusion is combinatorial.
- Off-diagonal Ramsey numbers (2026-12-26) — open for sharpening higher-clique bounds. Counting singleton splits alone cannot rule out a two-against-three split without a further incidence obstruction.
