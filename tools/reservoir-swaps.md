---
name: Reservoir swaps for joint block sums
does: Bounds joint point probabilities under sampling without replacement, even with short blocks.
use_when: A conserved total allows any one of several dependent constraints to be dropped.
kind: concentration
field: Additive combinatorics
status: proved
checked: Codex rederived the contraction by a pair-difference identity and tested the singleton obstruction.
source: https://arxiv.org/pdf/2612.33544 §2 Lemma 1 p. 2 and §3 Lemma 2 p. 3
found: 2026-12-22
---

## Statement

PROVED — Randomly permute every element of a finite abelian group of order \(n\) once, uniformly. Partition the positions into \(r+1\) fixed nonempty blocks of sizes \(b_i\), \(r\ge1\). Drop a largest block \(R\). For arbitrary targets on the other blocks let \(p\) be the probability of hitting all their sums. Then
\[
p\le (b_R+1)^{-r},\qquad |p-n^{-r}|\le(3/4)^m,\quad
m=\min(\min_i b_i,\lfloor n/8\rfloor)
\]
where the second bound assumes \(n\ge8\). A target on \(R\) is redundant if the targets add to the total and impossible otherwise.

## Why it works

Expose everything outside \(R\) except one slot per block. Each remaining constraint forces its slot while at least \(b_R+1\) choices remain. For accuracy, expand the indicators in characters. Each nonconstant term has a block carrying a nontrivial character \(\chi\). Pair \(m\) of its slots with \(R\). Conditioning on unordered pairs makes the orientations fair independent coins. Average those coins first, then reveal just the pairs successively to bound the product of absolute factors.

CHECKED — On the remaining \(M\ge3n/4\) elements put \(s=\sum\chi\), so \(|s|\le n-M\le M/3\). For distinct random \(a,b\) the mean squared chord is \(2(M^2-|s|^2)/(M(M-1))\ge16/9\). Thus the squared midpoint averages at most \(5/9<9/16\). Conditional Cauchy–Schwarz gives the contraction. Fourier inversion divides by the number of characters, cancelling their count.

## Limits

The error is absolute. For two singleton blocks forced to equal targets, \(p=0\) although \(n^{-2}>0\). In inclusion–exclusion, sum the first bound over compositions with a short part and reserve the exponential estimate for the rest. I did not audit the optimized truncation error.

## Tried on

- Yang–Mills (2026-12-22) — Failed as a direct reduction. Swapping two links generally changes their adjacent plaquette weights, destroying the conditional fair coins. The group hypothesis also excludes SU(2). No gap inference.
- Sequenceability problems (2026-12-22) — Open as a strategy for distinct partial sums. A typical occupancy estimate alone gives no lower bound for a perfect ordering.
