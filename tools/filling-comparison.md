---
name: Comparing boundary operators by closing spanning fillings
does: Use closed contractions to identify boundary realizations even with redundant or null generators.
use_when: Two constructions agree on glued diagrams but their state spaces and bases look different.
kind: comparison
field: Homotopy quantum field theory
status: conditional
checked: CHECKED by Codex. Derived a sufficient comparison lemma, its Hilbert space variant and a missing-sector counterexample.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/hqft-turaev-virelizier.html — §§7–8, HH 6.85–86 and 6.96–97, Theorem HH 9.44
found: 2026-12-28
---

## Statement

PROVED in the source setting via HH 6.86 with CITED gluing and spanning results. CHECKED below is an abstract sufficient version with explicit two-sided tests. For each boundary $S$ let two theories over the same field give spaces $V_j(S)$ with vectors $v^j_a$ indexed by common incoming fillings and covectors $w^j_b$ by common outgoing fillings. Require the vectors to span and the covectors to separate points in **each** realization. For every $S$ assume equality across $j$ of $w^j_b(v^j_a)$ for all pairs. Then there is a unique isomorphism $U_S$ matching the incoming vectors. For maps $A_j:V_j(S)\to V_j(T)$ equality of all closed values $w_b^j(A_j v_a^j)$ gives $U_T A_1=A_2 U_S$. Include disjoint union and unit tests for a monoidal comparison, using product generators spanning the tensor spaces.

## Why it works

CHECKED. On the free span of fillings the right kernel of the closed matrix is exactly the relation space by separation. Both realizations are the same quotient. Testing the intertwining defect against all outgoing fillings kills it. With reflected tests in Hilbert spaces and dense spans, equality of Gram matrices gives an isometry on the quotient, then a unitary on completion. Bounded maps suffice for the second step.

CITED. A layered braid book is cut at coupons. Collar contractions recover the rim factors, with rank $\Delta$ the sum of squares of neutral simple dimensions, required nonzero. HH 6.85 spans the connected state-sum spaces, and the surgery construction and gluing results supply the comparison. My symmetric sufficient conditions are distinct from the hypotheses of HH 6.86.

## Limits

Closed vacuum numbers alone miss invisible summands. Adding an orthogonal line to one target and extending the operator arbitrarily on it changes no tested entry. I did not verify the collar homeomorphisms or spanning theorem.

## Tried on

- Yang–Mills (2026-12-28) · ARGUED, open. For the scalar-to-full-field bridge S3, test a proposed dense scalar family in a common reflection-positive realization. For a candidate extra field state $v$, take finite Gram matrices $G$ of scalar words and $b_i=\langle v_i,v\rangle$. The squared residual is $\|v\|^2-b^*G^+b$ by orthogonal projection ($+$ denotes Moore–Penrose inverse). A positive lower bound along an exhaustive family kills this identification. A nonzero odd state against entirely even words would suffice. Passing still needs common mixed limits and the time-translation comparison. It gives no new decay estimate.
