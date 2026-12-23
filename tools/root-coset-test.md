---
name: Turning a cyclic product set into subgroup membership
does: Tests membership in a subgroup times a cyclic group by one word after adjoining a square root.
use_when: A witness contains an unknown power of one element and the presentation may be enlarged.
kind: algebraic
field: Combinatorial group theory
status: proved
checked: Reader verified the two-sheet action using the full coset space and the forward implication. No replay of the machine simulation.
source: Double coset construction https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000190-one-relator-membership-undecidable/tex/one-relator.tex#L104-L135 | Square root argument https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000190-one-relator-membership-undecidable/tex/one-relator.tex#L136-L154
found: 2026-12-22
---

## Statement

PROVED · The paper applies the following test to a reversible integer network. CHECKED · General form. Let \(G\) be any group, \(K\le G,\ t\in G\). Set \(E=\langle G,s\mid s^2=t\rangle\) and \(H=\langle K,s^{-1}Ks\rangle\). Then
\[
g\in K\langle t\rangle\quad\Longleftrightarrow\quad gs^{-1}g^{-1}s\in H .
\]
For \(t\) of infinite order the adjoining is an amalgam with an infinite cyclic group. For finite order \(m\) use a cyclic group of order \(2m\).

## Why it works

CHECKED · If \(g=kt^j\), commute \(t^j\) through \(s^{-1}\). Conversely let \(G\) act on the right on \(X=K\backslash G\). Write \(\chi\) for zero on the \(t\)-orbit of \(K\) and one elsewhere. On \(X\times\mathbb F_2\times\{0,1\}\), \(G\) moves the first coordinate alone. Define
\[
(x,e,0)s=(x,e+\chi(x),1),\qquad
(x,e,1)s=(xt,e+\chi(x),0).
\]
The flag toggles twice by the same amount, so \(s^2=t\). Both generating subgroups fix \((K,0,1)\). The test word takes this point to \((K,\chi(Kg),1)\). Membership forces \(\chi(Kg)=0\).

## Limits

CHECKED · The coloring witnesses nonmembership abstractly. It need not be computable. A further quotient of \(E\) can invalidate the converse if the action does not descend. In the paper the original product-set instance is obtained by representing wires as bijections of residue classes with two translation speeds.

## Tried on

- Yang–Mills (2026-12-22) · ARGUED, no use seen. The new group and discrete membership predicate supply neither probability weights nor a physical length bound.
