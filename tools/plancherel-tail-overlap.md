---
name: Plancherel affinity after deleting the first row
does: Bounds the change of a random Young diagram below its first row when the size increases.
use_when: Two tableau counts are indexed by the same lower shape but have different total sizes.
kind: comparison
field: Algebraic combinatorics
status: proved
checked: Reader checked the word injection, the exact second-moment sum and rounding in the optimization. Robinson–Schensted is taken as input.
source: Tableau notation https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000170-frege-mod-p-pigeonhole/tex/counting.tex#L5-L20 | Overlap lemma https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000170-frege-mod-p-pigeonhole/tex/counting.tex#L33-L84
found: 2026-12-22
---

## Statement

PROVED · For each partition \(\eta\), let \(w_r(\eta)=f^{(r-|\eta|,\eta)}/\sqrt{r!}\), with invalid shapes assigned zero and \(f^\lambda\) the number of standard Young tableaux. These are square roots of probabilities for the shape remaining after dropping row one under Plancherel measure. For integers \(r\ge1,\ b\ge2\),
\[
\langle w_r,w_{r+b}\rangle\ge1-2b^{3/2}r^{-1/4}.
\]

## Why it works

CITED · Robinson–Schensted makes the recording tableau uniform given its shape and consistent under taking prefixes of a uniform permutation. PROVED · In a tableau of size \(M=r+L\), let \(Y\) count the last \(L\) labels in row one. Let \(P\) be the probability the first \(b\) of these labels all land there. Counting the first \(r+b\) labels gives affinity \(P\sqrt{(r+b)!/r!}\).

CHECKED · Conditional on shape, moving specified row-one labels earlier injects tableaux into tableaux. In the word of row indices, remove the designated ones, reinsert earlier and keep the other letters in order. The prefix inequalities persist and deletion at the new positions reverses the operation. Thus each of the \(L\) labels is at least as likely to occupy row one as the last label. Removing its cell gives shape \(\lambda^-\) with count zero for an invalid removal. Jensen gives
\[
\mathbb E Y^2\ge L^2\sum_{\lambda\vdash M}(f^{\lambda^-})^2/M!=L^2/M
\]
since each smaller shape extends uniquely at the top. Conversely \(\mathbb E(Y-b)_+^b\le\mathbb E(Y)_b\le L^bP\), with falling factorial. Hence \(LP^{1/b}\ge L/\sqrt M-b\). In the nonvacuous range \(L=\lceil\sqrt b\,r^{3/4}\rceil\ge b\) gives an affinity to power \(1/b\) at least \(1-L/(2r)-b\sqrt r/L\). Apply Bernoulli.

## Limits

CHECKED · The bound gives convergence for \(b=o(r^{1/6})\). Without deleting row one the two shape distributions have disjoint supports. This is a marginal comparison, with no pathwise coupling asserted.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED, no use seen. Fixed SU(2) restricts representation shapes and adds action weights. The Plancherel cancellation already fails under arbitrary row restrictions.
