---
name: Local charge decisions by posterior affinity
does: Bound a missed correction by a product of a core ambiguity and a remote test error even after observing both.
use_when: A rare defect is hidden and alternative explanations can be separated by different noisy annuli.
kind: multiscale
field: Probability and statistical mechanics
status: proved
checked: Codex checked both Jensen reductions and the voting threshold on an abstract probability space.
source: https://hexagonmath.org/2612.06694v1 §3 one-step correction lemma and affinity estimate
found: 2026-12-26
---

## Statement

PROVED as the voting estimate. Work under a fixed background law. Let $\mathcal D_j\subseteq\mathcal F$, $p_A=\Pr(A\mid\mathcal F)$, $a_\mathcal F(A)=\mathbb E\sqrt{p_A}$. A required event $P$ is covered by finitely many $M_j$. The forbidden event is $N=\bigcup_i N_i$ for a finite or countable family. For each $i$ suppose an observable $T_i\in\mathcal F$ satisfies $P\cap T_i\subset B_i$, $N_i\cap T_i^c\subset B_i$, where $B_i$ has probability $q_i$ and is independent of $\sigma(M_j,\mathcal D_j)$ for each $j$. With $0<\eta<1$, vote on $V=\{p_N<\eta\}$. Then
$$a_\mathcal F(P\setminus V)\le2\eta^{-1/2}\sum_i\sqrt{q_i}\sum_j a_{\mathcal D_j}(M_j),\quad
a_\mathcal F(N\cap V)\le\sqrt\eta\,\Pr(N^c)/(1-\eta).$$

## Why it works

CHECKED. A miss costs at most $\mathbb E\sqrt{p_Pp_N}/\sqrt\eta$. Split each affinity at $T_i$. On it bound by $\sum_j\sqrt{p_{M_j\cap B_i}}$, off it by $\sum_j\sqrt{p_{M_j}p_{B_i}}$. Condition back to $\mathcal D_j$, using concavity of the root and geometric mean respectively. Independence now extracts $\sqrt{q_i}$ twice. A vote costs at most $\sqrt\eta$ times its probability and $\Pr(N^c)\ge(1-\eta)\Pr(V)$. For a curl, a cutoff constant on the core reads the net integer, with noise confined to the gradient annulus. Threshold at a half integer.

## Limits

Independence must include the local data. Pairwise independence of the two events alone is insufficient. Separate annuli need not be independent of one another. This is a one-step estimate. Local transport of neutral errors and iteration through masks require further geometry, not checked in full.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, open as a diagnostic. Condition on a separating collar to decouple Wilson interiors from outer annuli. Test whether two gauge-invariant reports distinguish a required from a forbidden defect with small conditional errors after averaging the collar. Reject a centre-only detector if it assigns the same record to distinct neutral excitations. No uniform error recursion obtained.
