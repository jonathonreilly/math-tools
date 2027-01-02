---
name: Factoring a chain by its unmatched letters
does: Recover a full spectrum with multiplicities from one or two representative matrices per reduced length.
use_when: Local moves preserve a stack reduction and only boundary terms see the orientation of unmatched symbols.
kind: algebraic
field: Quantum spin chains
status: proved
checked: CHECKED by hand the move intertwining and the two endpoint tests.
source: https://arxiv.org/pdf/2612.36700v1 §§III–IV pp. 7 and 11–14 Propositions III.2 and IV.2 and Theorem IV.3
found: 2026-12-29
---

## Statement

PROVED. Take words of length $L\ge1$ in $u,d,f$ as an orthonormal basis. On each adjacent bond add the three orthogonal projectors onto the individual lines spanned by $uf-fu$, $df-fd$ and $ff-ud$. Add diagonal penalties one each for initial $d$ and final $u$. Match each $d$ to the last still free earlier $u$ if possible. The unmatched word is $d^p u^q$, $p+q=k$.

For each $0\le k\le L$ take the bulk matrix $B_k$ in sector $(0,k)$. Its basis is the list of $k+1$ balanced pieces between and outside unmatched positions (total length $L-k$, prefix heights nonnegative and final height zero in each piece, $f$ flat). Let $A,Z$ test whether the first and last piece respectively are empty. The full spectrum is the multiset union of
- $B_0$ once,
- $B_k+A$ twice for $1\le k\le L$,
- $B_k+A+Z$ with multiplicity $k-1$ for $2\le k\le L$.

## Why it works

CHECKED. A matched pair cannot straddle an unmatched letter by the last-in-first-out rule. Replace unmatched letters in order without touching the pieces. A peak move stays inside a piece. Trading a flat across an unmatched symbol transfers that flat between pieces with the same coefficient for both orientations. Thus the bulk is identical. The left penalty is $\mathbf1_{p>0}A$, the right $\mathbf1_{q>0}Z$. Reverse the chain and exchange up and down to equate the two extremes.

## Limits

CHECKED. Unequal flat hopping coefficients destroy the shared bulk matrix. At $k=L$ each representative is scalar and the endpoint energies are 1 and 2 when both types occur. No check of the later eigenstate counts.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED untested as a diagnostic. Compare plaquette matrix elements between spin-network states with the same open strands but different intermediate channels. Any dependence on the intermediate spin kills pure relabeling. Even a success needs every copy in the heat trace.
