---
name: Sharing one-sided witnesses through a rectangle hitting set
does: Merge two existential searches without enumerating the Cartesian square.
use_when: Successful witnesses come in dense sets and one common index must pass both tests.
kind: construction
field: Formula depth
status: proved
checked: Codex by hand, checked both directions and the depth accounting
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000152-tight-krw-conjecture-false/tex/elementary.tex#L17-L82 (Elementary example, composition lemma)
found: 2026-12-22
---

## Statement

PROVED. Suppose $T_i$ and $y$ are length-$k$ binary codewords with minimum relative distance $\delta>0$. Let $h_1,\ldots,h_k$ be Boolean tests of $h$, with zero successes for a false input and at least $\delta k$ for a true one. Take $E\subseteq[k]^2$ meeting every rectangle of side cardinalities at least $\delta k$. Then
$$\bigvee_i(h(x_i)\land[y\ne T_i])=
\bigvee_{(a,b)\in E}\bigvee_{c=0,1}\left([y_a=c]\land\bigvee_{i:T_{ia}\ne c} h_b(x_i)\right).$$
For arbitrary $y$ gate both sides by code membership.

## Why it works

CHECKED. For a fixed $i$ the two witness sets have Cartesian product either empty or large in each direction. The same $E$ works for all $i$. Sampling $s>k\ln4/\delta^2$ uniform pairs suffices for existence since the failure probability is at most $4^ke^{-s\delta^2}$. With $k$ rows, fixed $\delta$, membership and each inner test of depth $\log_2 k+O(1)$, balancing ORs gives $3\log_2 k+O(1)$. The $y$ inputs enter only $\log_2 k+O(1)$ levels below the root, so they may themselves cost $2\log_2 k+O(1)$.

## Limits

Two-sided errors or sparse successes defeat the identity. Only the independent elementary construction was assessed. The stronger claims elsewhere in the note are outside this entry.

## Tried on

- Yang–Mills (2026-12-22) — No direct use for pressure. Existence of witnesses says nothing about their Boltzmann mass.
- Weak KRW conjecture (2026-12-22) — ARGUED, open. Stress-test proposed hard inner functions for a one-sided family of this form before assuming additive depth.
