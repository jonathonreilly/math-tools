---
name: Many small witnesses to failure of interpolation
does: Convert independence modulo a code with a distance bound into a sharp lower bound on the number of small restrictions retaining independence.
use_when: A union bound over local failures is large and one global failure should force many of them.
kind: local-to-global
field: Coding theory and combinatorics
status: proved
checked: CHECKED by Codex by an alternative rank argument and equality examples. Read both the Lean proof for one word and the paper proof for several.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000005-pq-voprf/lean/Sylvanite/Spec/Lemmas/Math/Nizk/Subsets.lean#L22-L111 cw_insert_iff and card_bad_subsets | https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000012-pq-zcash/notes/short-proofs/reed-solomon-polynomial-multipliers.md#3-proof-of-theorem-1 §3, Lemma 1 and Step 1
found: 2026-12-22
---

## Statement

**PROVED.** Let \(S\) have \(m\) distinct points of a field \(F\), \(C_d(S)\) the restrictions of polynomials of degree \(<d\), coordinatewise for values in \(F^w\). Suppose \(W_1,\ldots,W_\nu\) are independent modulo \(C_d(S)\) over \(F\), \(m\ge d+\nu,\ d\ge0,\ \nu\ge1\). At least
\[
 \binom{m-\nu}{d}
\]
subsets of size \(d+\nu\) preserve that independence. In particular, one nonpolynomial word fails a random \((d+1)\)-point test with probability at least \((d+1)/m\). Here nonpolynomial means outside \(C_d\). This bound is sharp.

## Why it works

In 000005 pivot at \(x\). Fitting a degree \(<d\) polynomial through the pivot is equivalent for \(d>0\) to fitting the divided differences at degree \(<d-1\). Split tests by whether they contain \(x\), then use Pascal's identity. If the remainder fits, every \(d\)-subset of it determines the same fit, so every test including \(x\) fails. At \(d=0\) find a nonzero value.

In 000012, deleting a point is unsafe only if a nontrivial combination of the words equals a codeword outside that point. The resulting single-point errors on distinct coordinates are independent. More than \(\nu\) unsafe points would give a nonzero codeword supported on at most \(\nu+1\) points by killing the \(\nu\) coefficients. At a stage of size \(s>d+\nu\) it would vanish on at least \(d\) points. Thus there are at least \(s-\nu\) safe deletions. Multiply down to \(d+\nu\) and divide by \((m-d-\nu)!\).

**CHECKED independently.** The lifted evaluation matrix with polynomial columns and the \(\nu\) extra columns has full column rank. Remove all individually rank-essential point blocks at once. If there were at least \(\nu+1\), remove exactly \(\nu+1\). Each costs at least one rank, since each has a column combination supported on it alone. The remaining \(d\) or more blocks already have rank at least \(wd\), a contradiction. This proof also works for a linear code of dimension \(wd\) whose projection on any \(d\) blocks is injective. Equality holds for \(\nu\) scalar indicators on distinct points, since every successful restriction must contain all of them.

## Limits

The count concerns exact rank. Tiny singular values can survive. Repeated points, approximate fits or a code without the stated restriction property need new bounds. To use the count probabilistically, divide the expected number of local witnesses by this lower bound. No independence between tests is needed.

## Tried on

- **Yang–Mills (2026-12-22) · ARGUED.** No direct use for the pressure test. An attempted fit to a few couplings fails the hypothesis unless one first proves finite-dimensional dependence. Exponential weights alone give no such interpolation degree.
- **List decoding of Reed–Solomon codes · PROVED application in 000012.** See [polynomial multipliers](polynomial-multipliers.md) for how the divisor changes the probability bound.
