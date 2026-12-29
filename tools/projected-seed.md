---
name: Projected coset test for a one-hole design
does: Reduce exact triple coverage by an affine orbit construction to one field value per eligible seed and column triple.
use_when: Translations span two independent coordinates and one symbol per group must remain fixed.
kind: computation-to-proof
field: Combinatorial designs
status: proved
checked: CHECKED by the reader, all ten column triples directly from the seed rows in Lean 4.33.1, with propext only. The general implication is by hand.
source: https://arxiv.org/pdf/2612.40199 §4, Lemma 4.1, pp. 7–8
found: 2026-12-26
---

## Statement

**PROVED** (abstracted). Let a plane $P=\langle X,Z\rangle\subset\mathbb F_q^k$, $k\ge3$, project bijectively onto every coordinate pair. Take seed rows in $(\mathbb F_q\cup\{\infty\})^k$ with at most one infinity, exactly one row having infinity in each fixed column. Translate by every element of $P$, fixing infinities. These rows cover exactly once every triple on distinct columns with at most one infinity iff for every $i<j<k'$ the seeds ordinary on those columns give each field element once under
\[
r\longmapsto D_{jk'}r_i+D_{k'i}r_j+D_{ij}r_{k'},\qquad D_{ij}=X_i Z_j-X_j Z_i .
\]

## Why it works

**CHECKED** The form kills both projected generators by alternating expansion and is nonzero. Each value therefore indexes exactly one coset of the projected plane. A triple with one infinity instead fixes a seed and two ordinary coordinates, hence a unique translation.

**CHECKED** For the paper's $q=59$, length five seed, [Lean source](../work/Seed.lean) and [kernel log](../work/Seed.log) check the row shape, hole multiplicities, pair determinants, and for all ten triples a list of length 59 whose bit mask contains every residue. The check uses unnormalized determinants directly, independently of the paper's two normalized tables and cyclic reduction. The declarations use kernel reduction with propext only.

## Limits

The kernel checks the finite predicates. The linear algebra interpreting them and the recursive design theorem are hand arguments. The formulas use field arithmetic. A nonzero minor in a general ring may be a nonunit.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26) — No use seen. Surjectivity of small projections does not determine global sector weights.
