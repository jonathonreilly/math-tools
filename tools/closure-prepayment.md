---
name: Preparing a closure against weighted targets
does: Finds a small initial space after which a single added space has bounded closure growth and large overlap with few targets.
use_when: Closure has a linear global dimension bound but one step can cause a large jump.
kind: local-to-global
field: Combinatorics and proof complexity
status: proved
checked: Reader checked the cost inequality, stopping and dimension budget, including the strict threshold. No check of random expansion.
source: Space budget https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000174-random-3cnf-hard-for-res-parity/tex/criterion.tex#L37-L47 | Preparation lemma https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000174-random-3cnf-hard-for-res-parity/tex/criterion.tex#L82-L101 | Two halves of a walk https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000174-random-3cnf-hard-for-res-parity/tex/criterion.tex#L128-L163
found: 2026-12-22
---

## Statement

PROVED · Global-domain version. In a finite-dimensional vector space let \(C\) be an extensive monotone closure with \(\dim C(X)\le\beta\dim X,\ \beta\ge1\). Allowed increments \(A\) and finitely many targets \(B\) have dimension at most \(r\ge1\). Give the targets nonnegative weights summing to one. For \(\nu,\delta>0\) put \(R=2\beta r,\ K=r/(\nu\delta)\) and
\(c(X)=\dim X/r-\dim C(X)/R\).
Given \(X\), there is \(Y\supseteq X\) with \(c(Y)\le c(X)+K\) such that, simultaneously for every allowed \(A\), writing \(W=C(Y),\ V=C(Y+A)\),
\[
\dim V-\dim W\le R,\qquad
\Pr_B[\dim(B\cap V)-\dim(B\cap W)\ge\delta]\le\nu.
\]
It suffices to have the closure on inputs of dimension at most \(2r(c(X)+K)+r\).

## Why it works

CHECKED · Append a violating increment. A violation of the second bound increases \(\mathbb E_B\dim(B\cap W)\) by more than \(\nu\delta\), and that potential never exceeds \(r\). For every step the cost increases by at most \(1-(\dim V-\dim W)/R\), which is negative for a violation of the first bound. Thus at most \(K\) steps can increase cost. Every violation strictly enlarges \(W\), and \(c(Y)\ge\dim Y/(2r)\) keeps even the next trial within the domain. In the note, the resulting small exceptional weight is used before reweighting the targets at the midpoint of a walk.

## Limits

CHECKED · The bound controls overlap for each increment separately. The exceptional targets may depend on it. With many orthogonal lines and one matching increment per line, each bad set can be tiny while their union is everything. No metric closeness follows from exact intersection dimension.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED, untested. Consider closing a truncated observable span under one block of transfer and conditioning. Check the image of a single character as the spin cutoff rises. Unbounded rank expansion rules out a cutoff-independent \(\beta\) in this formulation. Small exceptional dimension alone would still miss a slow eigenvector.
