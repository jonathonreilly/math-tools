---
name: One-sided counting by verified subtraction
does: Detects a distinguished zero by counting a superset exactly and subtracting verified nonzero witnesses.
use_when: Local lists can be incomplete but a quotient count is cheap and exact within each block.
kind: computation-to-proof
field: Additive combinatorics
status: proved
checked: Reader checked rank degeneracy, conditioning, distinctness and union bounds. No verification of conversion to a solver on random inputs.
source: Counting and subtracting https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000187-3sum-worst-to-average/tex/sums.tex#L30-L64 | Common quotient in each row https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000187-3sum-worst-to-average/tex/reduction.tex#L30-L43
found: 2026-12-22
---

## Statement

PROVED · Block form of the counting argument. Split a finite collection of vectors \(z_i\in\mathbb F_q^b\) into at most \(B\) blocks of size at most \(q^d/16\). Choose \(1\le\kappa<d\) with \(q^\kappa\ge16\). In each independent round draw a uniform linear map \(\Lambda:\mathbb F_q^b\to\mathbb F_q^d\). Per block take \(d-\kappa\) independent uniform vectors in the target, independent of the map, with span \(V\). Dependence across blocks is allowed.

Only full-rank blocks can be cleared. Count all indices with \(\Lambda z_i\in V\) in that block. Check a proposed list, retaining distinct indices satisfying this condition with \(\Lambda z_i\ne0\). Clear when the counts agree. Assume that conditional on the map and the block's vectors each eligible nonzero candidate is omitted with probability at most \(2q^{-d}\). After \(l\) independent rounds a zero's block is never cleared, and the probability any zero-free block was never cleared is at most \(B4^{-l}\).

## Why it works

CHECKED · Degeneracy costs at most \(\sum_{j<d-\kappa}q^{j-d}\le q^{-\kappa}\). A fixed nonzero vector collapses with probability \(q^{-d}\). In a zero-free block these collisions together cost at most \(1/16\), and omissions cost at most \(1/8\). Thus the failure probability per round is at most \(1/4\). No independence of omissions is needed. A real zero always leaves a deficit.

PROVED · For triples indexed by a finite abelian group, with \(z=A(x)+B(y)+C(w)\) and \(x+y+w=0\), write \(p=\pi_V\Lambda\) for the quotient map composed with the linear map. Convolve the indicators of the graphs of \(pA\) and \(pB\) on the product of the index group and the quotient. Reading at \((-w,-pC(w))\) gives the candidate count for fixed \(w\). The same quotient must apply to every summand in that convolution.

## Limits

CHECKED · Distinct means distinct **indices**, even for equal vectors. If duplicate receipts are counted, a duplicate can hide an actual zero. A surviving block by itself is only probabilistic evidence. The exact one-sided conclusion is exclusion by clearing.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED, no use for pressure. Real weighted cancellations and an unknown exact total prevent this subtraction. It could audit completeness of a finite combinatorial certificate with a separately known count.
- 3SUM conjecture (2026-12-22) · ARGUED, the original context. A gain needs a listing bound conditional on the local data, beyond average success.
