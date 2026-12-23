---
name: Exact transition correction followed by splitting states
does: Reduce large entries of a finite transition problem while transporting the original reward and solution exactly.
use_when: A Markov computation needs small individual transition weights yet uncontrolled duplication is expensive.
kind: construction
field: Probability and complexity theory
status: conditional
checked: Codex verified the row correction, substochasticity and a balanced copy construction. The source's bounded growth algorithm was not checked.
source: https://arxiv.org/html/2610.17090v1 §9.3.1 on family 103, §4
found: 2026-12-22
---

## Statement

**CITED** architecture, **CHECKED** sufficient finite version. Let $C$ be a finite nonnegative substochastic matrix, $e$ a reward vector and $I-C$ invertible. Choose $0\le E\le C$ entrywise with $I+E$ invertible. Set $D=C-E+EC$ and $e'=(I+E)e$. Then $D$ is substochastic and $(I-D)^{-1}e'=(I-C)^{-1}e$.

Give state $j$ an integer number $m_j\ge1$ of copies and put $\widetilde D_{(i,a),(j,b)}=D_{ij}/m_j$ with reward $e'_i$ at each copy of $i$. The solution at every copy equals the original one. To cap every entry by $\delta>0$ one may use $m_j=\max(1,\lceil\max_i D_{ij}/\delta\rceil)$.

## Why it works

The subtracted transitions are replaced by taking one additional step, with the skipped reward included. Nonnegativity follows from $E\le C$. Since $D1=C1-E(1-C1)\le C1$, no mass is added. The factorization $I-D=(I+E)(I-C)$ proves exactness. With replication $R$ and per-state averaging $P$, $PR=I$ and $\widetilde D=RDP$. On lifted vectors it intertwines, while it vanishes on $\ker P$. Its resolvent problem is therefore uniquely solvable. On a strictly upper triangular transition graph every such $E$ automatically satisfies the invertibility condition.

## Limits

Uncontrolled duplication can make the method useless. The number of copies is bounded above by $n+\delta^{-1}\sum_j\max_i D_{ij}$ for $n$ states. To guarantee at most doubling by this bound one needs that column-maximum sum at most $n\delta$. The source uses detectors and repeated corrections to manage growth. This elementary version makes no claim to implement them. The correction changes the spectrum and need not preserve reversibility.

## Tried on

- Yang–Mills (2026-12-22) — **ARGUED, failed as direct gap transfer.** The corrected matrix has the same reward solution but generally different eigenvalues. Even for $C=[c]$, $E=C$, the result is $[c^2]$. A proof must preserve physical time and compare forms separately.
