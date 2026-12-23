---
name: Coincidence potentials on a partition tree
does: Bound the total cost of guessing representatives by a squared binomial coefficient independent of tree depth.
use_when: Within each split arbitrary transversals are easy to analyze but naming representatives is expensive.
kind: counting
field: Combinatorics of random codes
status: proved
checked: Codex checked the denominator by counting pairs of subsets and the uniform column expectation by rank.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000202-random-codes-optimal-list-decoding/random-codes-optimal-list-decoding.pdf (§§3–4, pp. 7–9, Lemmas 3.5–3.6 and 4.2)
found: 2026-12-22
---

## Statement

**PROVED** by the tree argument, stated without the unnecessary linear structure in the lower bound. Let a rooted tree partition \(m\) labeled leaves recursively into at least two nonempty parts per internal node. Color every leaf. At node \(P\) sample one uniform leaf per child independently. For \(\lambda>0\) put
\[
 W_P=1+\sum_{|J|\ge2}\lambda^{|J|-1}
 \Pr(\text{the samples in children }J\text{ have equal colors}).
\]
If a particular color occurs \(a\ge1\) times, then
\[
 \prod_P W_P\ge\lambda^{a-1}\binom{m-1}{a-1}^{-2}.
\]
For points in \(\mathbb F_q^k\) colored by a uniform linear functional, partition each node according to first entry in a nested flag of affine spans of an ordered affine basis of its points. At a split into \(r+1\) children,
\(\mathbb E W_P=1+\sum_{s=1}^r\binom{r+1}{s+1}(\lambda/q)^s\).

## Why it works

**CHECKED.** At a split let \(m_j,a_j\) be sizes and color counts. If only one child contains the color, use \(W_P\ge1\). Otherwise take \(J=\{j:a_j>0\}\). Its term pays \(\lambda^{|J|-1}\prod_J a_j/m_j\). Combining child bounds leaves denominator
\(\prod_J\binom{m_j}{a_j}\binom{m_j-1}{a_j-1}\).
Split \(J\) into two nonempty groups. In one copy of the subset count prescribe a point in every child of the first group, in the other do so in the second group. Each copy counts size-\(a\) subsets containing at least one *fixed* point, hence costs at most \(\binom{m-1}{a-1}\). In a flag each transversal is affinely independent, giving \(s\) independent difference equations for \(s+1\) colors to agree.

## Limits

Node potentials share the coloring. Multiplying their expectations as if independent is invalid. The paper multiplies over independent columns for each fixed partition, bounds all partitions simultaneously and uses \(\sum_P r_P=m-1\). I did not check the final alphabet optimization.

## Tried on

- **Yang–Mills (2026-12-22), ARGUED, untested.** For a nested partition of polymer supports try counting many interchangeable witnesses without naming their locations. Reject if a split has no uniform transversal bound or if twice the subset entropy exceeds the action saving. No independence for arbitrary Wilson columns.
