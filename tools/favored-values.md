---
name: Small covers for frequently selected values
does: Turn short records of choosing from random candidates into a common family of small sets covering high selection probabilities.
use_when: The posterior on candidates given a complete record is independent of an unknown environment.
kind: counting
field: Information theory and communication complexity
status: proved
checked: Codex checked the likelihood score, batch variance, code length and constants by hand.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000100-short-collisions-stb-bound/short-collisions-stb-bound.pdf §7.1, Lemma 7.4, pp. 17–18
found: 2026-12-22
---

## Statement

**PROVED** (Lemma 7.4, with the size conditions on the logarithm explicit). In each of a finite family of environments draw $D$ independent uniform candidates $Y_i$ in $[N]$, $N\ge16$. The finite record $T$ includes either a selected index and its actual value or abstention. A single prefix-free binary code for records has mean length at most $b>0$ in the environments considered. Assume the posterior law of the candidates given a possible record is the same in every environment allowing it. Let $1\le\lambda\le D$, and choose a positive integer $L$ with $N e^{-6L/8}\le1/4$.

There is a common family of at most $2^{1548 bLD/\lambda}$ sets of size at most $8bN/\lambda$ such that in each environment one set contains **all** values selected with probability at least $\lambda/N$.

## Why it works

**CHECKED**. For each $y$ put $r_i=N\Pr(Y_i=y\mid T)$, $X=\sum_i(1-\sqrt{r_i})$. This statistic is computable from the record and the common posterior. Its mean $h=\frac12\sum_i\mathbb E(1-\sqrt{r_i})^2$ obeys
$$
 \sum_y h(y)\le bN/2,\qquad
 h(y)\ge N\Pr(y\text{ selected})/4,\qquad
 \mathbb E X(y)^2\le2D h(y).
$$
The first uses $r\log r\ge2(r-\sqrt r)$ in natural logs, independence of candidates and the entropy bound for a prefix code. The second uses $r_i=N$ for the recorded selection and $N\ge16$. The third is Cauchy–Schwarz.

Average $\lceil128D/\lambda\rceil$ independent records per batch and accept a value if the mean reaches $\lambda/8$ in at least half of $6L$ batches. Chebyshev gives error at most $1/4$ per batch between $h\ge\lambda/4$ and $h\le\lambda/16$. **CITED** Hoeffding and a union bound give simultaneous success with probability at least $3/4$. The size follows by summing $h$. By Markov the total length is at most twice its mean with probability at least $1/2$. A good short sequence therefore exists. Kraft's inequality on concatenations of a fixed number of codewords bounds the family size.

## Limits

The individual scores can be signed. The result selects a different set per environment from one common family. An environment-dependent posterior breaks the counting step, and $\lambda\le8b$ makes the size guarantee vacuous.

## Tried on

- Yang–Mills (2026-12-22) — **ARGUED**, untested for compressed records of exceptional blocks selected from independent uniformly proposed locations. Test whether the record reveals the decision path enough that the location posterior ceases to depend on the field. Recording all tested locations may make $8b/\lambda\ge1$. No direct spectral consequence.
