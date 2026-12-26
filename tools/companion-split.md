---
name: Complementary growth by reserving a companion
does: Finds a bipartition on which both set-function values reach twice the part size.
use_when: One of two inequivalent additions grows dimension, and repeated classes need a separate bound.
kind: counting
field: Tensor rank
status: proved
checked: CHECKED by Codex by a greedy deletion proof with the two-element endpoint isolated.
source: https://hexagonmath.org/2612.08207v2, Section on splitting the axes and proving doubling, Splitting the axes lemma
found: 2026-12-26
---

## Statement

PROVED. Let $|T|=t\ge4$, with equivalence classes $[x]$, and $h:2^T\to\mathbb Z_{\ge0}$. Require
1. $h(\{i\})\ge2$, and $h(\{i,j\})\ge4$ for $i\not\sim j$.
2. If $1\le|S|\le t-3$ and $i,j\notin S$ are inequivalent, at least one addition raises $h$ by two or more.
3. Each $x$ has $r\not\sim x$ such that for all $B\subseteq[x]$ and $y\in[r]$, $|B|+2\le t$ and $h(B\cup\{y\})\ge2(|B|+1)$.

Then some nonempty proper $I$ has $h(I)\ge2|I|$ and $h(T\setminus I)\ge2|T\setminus I|$. Any universal upper bound $N+2$ on these sums forces $N\ge2t-2$.

## Why it works

CHECKED. Accumulate a good removed set, starting empty. While two classes each have duplicates among survivors, offer one from each and remove an allowed choice. All classes remain. Let $x$ represent the only repeated class, or any class if none repeats. Reserve the unique survivor $y$ of its companion class. While two inequivalent survivors other than $y$ remain, offer them. At size two, the pair is inequivalent since $y$ was unique. With more than two left, all others must come from the original repeated class. Condition 3 now pays for the survivor set. The first removal uses the singleton bound.

## Limits

This needs no submodularity. Without a companion even a single class with singleton values two and all larger values zero defeats the conclusion. I did not verify the paper’s construction of companions in every rank case.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED no immediate use. Splitting modes requires a uniform dimension gain and an upper bound on the two complementary ranks. Neither controls Boltzmann weights.
