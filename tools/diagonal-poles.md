---
name: Forcing numerator roots by aligning a diagonal
does: Turns vanishing polygon moments into restrictions on repeated projected coordinates.
use_when: A short closed walk projects to a polygon and closure gives low-degree moment equations.
kind: rigidity
field: Finite geometry and extremal graphs
status: proved
checked: CHECKED the rational identity, degree loss and residues by hand.
source: https://hexagonmath.org/2612.05741v1 §§2–5, polynomial lemma and pole tests
found: 2026-12-22
---

## Statement

PROVED. Work over any field. Let a cyclic list of $n=6$ or $7$ planar points with consecutive triples noncollinear start with $(0,0),(1,0),(0,1)$. For each oriented side $(X,Y)\to(U,V)$ write $W=XV-UY$. Suppose the sums of $W$ times each of $1,X+U,X^2+XU+U^2$ vanish. Put
$$P(T)=\prod_i(T-x_i),\qquad D(T)=\sum\frac{V-Y}{(T-X)(T-U)}.$$
Then $PD=0$ for six and $PD=T\prod_{i=3}^6(1-x_i)$ for seven. If $PD=0$, no projected coordinate occurs just once, and no abscissa supports exactly one vertical side.

## Why it works

CHECKED. Subtract $V/(T-U)-Y/(T-X)$ from each summand of $TD$. The remaining numerator is $W$. Telescoping and expansion at infinity give $D=O(T^{-6})$ formally. Clearing denominators gives degree at most $n-6$. Every side misses at least one of the two nonadjacent zero abscissae, so $T$ divides every summand even with other repetitions. Evaluate at one for the coefficient. A singleton gives residue incoming slope minus outgoing slope. A sole vertical side gives a double pole that simple poles cannot cancel.

## Limits

PROVED application. The graph lift has additional moment factors of two and six. Characteristic two or three can lose equations. Check vanishing in the chosen axes before normalizing. I did not audit the generic last-moment elimination or cycle counts.

## Tried on

- Yang–Mills (2026-12-22). ARGUED. No direct use for weighted noncommutative loop products without additive moment constraints.
- Even-cycle Turán problem (2026-12-22). ARGUED, open. In a proposed high-girth lift, first count forced roots with multiplicity against the numerator degree. A surviving polynomial needs further moments.
