---
name: Realizing graded pages from ranks and parity
does: Decides whether two graded spaces can be the endpoints of a sequence of homology pages of freely chosen degrees.
use_when: Only existence of pages is required and no filtration, naturality or differential degrees are prescribed.
kind: construction
field: Knot homology
status: proved
checked: Codex constructed the differentials and proved necessity including the degree-zero case.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/dowlin-kh-hfk-spectral-sequence.html §§3, 5–6, DX 2.4 and 2.7
found: 2026-12-28
---

## Statement

**PROVED** endpoint construction used in DX 2.4. **CHECKED** abstract equivalence over any field. Let $U,V$ be integer-graded vector spaces of finite total dimension. There are pages starting at $E_2=U$, eventually constant at $V$ up to graded isomorphism, with $E_{r+1}\cong H(E_r,d_r)$ for square-zero maps of some homogeneous degree $k_r$ chosen separately on each page, iff
$$\dim U_j\ge\dim V_j\quad(\text{all }j),\qquad \dim U-\dim V\equiv0\pmod 2.$$
A permitted grading shift must be fixed simultaneously for all degrees before testing.

## Why it works

**CHECKED** homology in a degree is a subquotient of that degree, and a differential of rank $b$ removes $2b$ dimensions in total. Conversely reserve a graded copy of $V$ in $U$, pair the remaining homogeneous basis elements arbitrarily and orient each pair. Group pairs by target degree minus source degree. For each difference use one page mapping those sources to those targets and everything else to zero. All its pairs disappear on taking homology. Distinct pairs in a single degree work too. At most one nonzero page per distinct difference is needed.

**CITED** in the application the height filtration gives bounds with a factor $2^{n-1}$ on both sides. Cancel it before constructing pages. The endpoint on the Floer side uses the mirror and degree $2M-2A$ with a common shift.

## Limits

This does not produce Dowlin's filtered complex, compute its maps or give functoriality. For two source vectors both of degree zero and zero target, the numbers pass but a prescription forbidding degree zero makes cancellation impossible. I did not check the signed disk counts, designed-grid cube data or the rank inequalities.

## Tried on

- Yang–Mills (2026-12-28) — **ARGUED, no use seen.** Counting cancellations without sizes permits arbitrarily small nonzero differentials. Rescaling a differential preserves homology and destroys any uniform lower singular-value claim.
