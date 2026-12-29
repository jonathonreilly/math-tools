---
name: Counting common outputs with staggered carries
does: Count the intersection of two reverse-and-add images by buffering one unmatched digit between the two inward scans.
use_when: Two descriptions of the same word pair its letters about centers displaced by half a position.
kind: counting
field: Digit combinatorics
status: proved
checked: CHECKED (Codex) by deriving the transition inverse, initial branches and interpolation budget. The transfer tables were not replayed. Direct enumeration in bases 3–14 also matched the unweighted generating functions at every width with $b^L\le500000$.
source: https://github.com/ParthGoyalll/mirroradd/blob/42cb46d3a613c2cec84cafb780f050c94320c25b/paper/Paper_A.pdf pp. 9–10, 16, 21–25, Thms 4.1 and 6.2
found: 2026-12-28
---

## Statement

PROVED. In integer base $b\ge3$ add a positive integer to the integer formed by reversing its digits. Keep any final carry. Let $o_L$ count distinct $L$-digit sums with predecessors of **both** widths $L,L-1$. Then
$$
\sum_{L\ge1}o_Lx^L=
\begin{cases}
x^2/(1-x-x^2-x^4)& b\text{ odd},\\
(x^3+x^4)/(1-2x^2-3x^4-x^6)& b\text{ even}.
\end{cases}
$$
The same scan with weights counts the sum over outputs of the **product** of their two predecessor counts.

## Why it works

PROVED. Number from the units end. Store for each width the low incoming and high outgoing carries $(u,q)$. Given output digits $l,h$, the mirrored input sum satisfies
$s=l+bv-u=h+bq-p$ with new bits $(v,p)$. Require $0\le s\le2b-2$, and $s>0$ at the outer pair. CHECKED uniqueness since $bv+p=h-l+bq+u$ has four distinct values. Assign weight one for counting words, or count ordered input pairs of sum $s$ (exclude a zero leading digit on the outer pair).

Start with carries $(0,0),(0,1)$. The top digit is 1, forcing the full-width outer sum and units digit to be 1. For $L\ge3$ the shorter width now forces $v=1$ and next high digit $1+p$. Alternate the widths, generating one new low, then one new high digit, using the last emitted digit as partner. Stop after all letters have been read. A finished even width requires matching carries, an odd width requires $l+bq-u$ even in $[0,2b-2]$ at its middle digit (nonzero input if width one). For $L=2$ only odd bases admit 11.

PROVED by table in the paper. From $b=7$ there are 22 states on each side, digits only within two of either end. Substitution makes the comparisons affine with stable signs. Only center parity survives. For the weighted recurrence of order five, CHECKED the finite verification principle. Two steps have degree at most two in $b$. Residuals for indices $6,\ldots,27$ have degree at most 54, so 55 bases per parity suffice. Cayley–Hamilton propagates those 22 zeros at fixed base.

## Limits

ARGUED. The finite dimension and degree must hold **before** extrapolation. Small bases 3–6 need separate tables. Base two permits $v=0$ on the shorter outer pair. I did not verify every reachable state, recurrence coefficient or numerical table.

## Tried on

- Yang–Mills (2026-12-28) — ARGUED no bounded carry state for a Wilson boundary. Growing representation labels defeat direct interpolation.
- Decimal 196 problem (2026-12-28) — ARGUED open. Count ambiguity in the reverse tree. The test says nothing about an individual forward orbit without control after repeated preimages.
