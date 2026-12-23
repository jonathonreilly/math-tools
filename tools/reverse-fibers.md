---
name: Reverse pairing of multiplicity levels under dilation
does: Lifts coverage on a quotient circle to an exact additive identity in the original circle.
use_when: A dilation crosses a density threshold and individual lifts leave a finite kernel ambiguity.
kind: local-to-global
field: Additive combinatorics
status: proved
checked: CHECKED all steps by hand, including the strict threshold and pairing.
source: https://hexagonmath.org/2612.05757v1 proof after Raikov's lemma, scale choice through lifting
found: 2026-12-22
---

## Statement

PROVED. Let $A\subset\mathbb R/\mathbb Z$ be Lebesgue measurable with normalized measure $m(A)>1/4$. Every $t$ is $a+b-2c$ with $a,b,c\in A$. The doubled term is a single dilate. The open arc $(0,1/4)$ misses $1/2$ at equality.

## Why it works

PROVED. Raikov's bound gives $m_*(E+F)\ge\min(1,m(E)+m(F))$ for nonempty measurable sets. For positive measures $a,b$ choose a translate of $F$ with overlap $ab$ by continuity and the mean. Replace the pair by union and intersection. Their sumset lies in the previous translated sumset. Measures iterate to $(a+b-ab,ab)$ with the first increasing to $\min(1,a+b)$. A translate of the first set is in each finite sumset.

CHECKED. Write $rA$ for the dilate by an integer $r$. If $m(A)\ge1/2$ intersect $A+A$ directly with $t+2A$. Otherwise a density point on arcs of length $1/r$ gives $m(rA)\to1$ as $r$ grows. Take the first dyadic crossing $m(nA)<1/2\le m((2n)A)$. Let $A_i$ denote points with at least $i$ of their $n$ preimages in $A$. Then $\sum_{i=1}^n m(A_i)=nm(A)$. Some pair $A_i,A_{n+1-i}$ has measure sum greater than $1/2$. Both are nonempty since each lies in $nA$. Their sum meets $nt+(2n)A$. For $x+y=n(t+2c)$ so obtained, pair every lift $a$ of $x$ with $t+2c-a$ in the other fiber. This bijection matches at least one good pair since the good counts sum to more than $n$.

## Limits

ARGUED. The proof requires growth of dilated images, a sumset bound downstairs and a genuine bijection between fibers. The averaging step is sensitive to strict inequality.

## Tried on

- Yang–Mills (2026-12-22). ARGUED, untested. A central quotient permits finite fiber matching for a fixed product. Test whether the good sets occupy complementary fractions on matched fibers. Squaring in SU(2) is not a group homomorphism, and an existence argument supplies no weighted trace estimate.
- Finite cyclic covering thresholds (2026-12-22). ARGUED. In prime order, doubling is bijective, so the density crossing cannot improve an exact finite-size bound directly.
