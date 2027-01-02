---
name: Marked Munn trees for two directional products
does: Decide equality of free inverse disemigroup terms by a finite subtree, endpoint and one marked edge.
use_when: Products must remember which factor is distinguished even after cancellation of inverse steps.
kind: algebraic
field: Semigroup theory
status: proved
checked: I checked product and inverse formulas, reversed marks and the spanning detour.
source: https://arxiv.org/pdf/2612.35872v1 Definition 2.1, Theorems 6.16 and 7.5, Proposition 7.4, pp. 30–33
found: 2026-12-26
---

## Statement

**PROVED.** On nonempty generators \(X\) take two associative products \(L,R\) written infix. Require
\[
 xL(yLz)=xL(yRz),\quad (xLy)Rz=(xRy)Rz,\quad (xRy)Lz=xR(yLz).
\]
Require also \((x^{-1})^{-1}=x\), \(x*x^{-1}*x=x\) for either product, \(e_x=xLx^{-1}=xRx^{-1}\), and \(e_x L e_y=e_y R e_x\).

In the free group Cayley tree take a finite subtree \(\Gamma\) containing \(1\) and at least one edge, an endpoint \(g\in\Gamma\) (not necessarily a leaf), and one positive edge \(e=(u,x,ux)\) in the tree. The triples form the free algebra of these identities. For a second triple \((\Delta,h,f)\) both products give tree \(\Gamma\cup g\Delta\) and endpoint \(gh\). Keep \(e\) for \(L\) and \(gf\) for \(R\). Inversion gives \((g^{-1}\Gamma,g^{-1},g^{-1}e)\). The generator \(x\) has the edge from \(1\) to \(x\) as its entire tree, endpoint \(x\), and that edge marked. Compare triples literally.

## Why it works

**PROVED, key moves CHECKED.** Concatenation translates the second path, and reversal changes the origin. Union and translation verify the identities. A marked backward traversal may be replaced by backward, marked forward, backward on that edge using the inverse identities. For a spanning walk \(p=a\hat e b\), prepend \(pp^{-1}\) and append \(p^{-1}p\), preserving the central mark and the value. Both exterior walks now span the whole tree. Their actions factor through the quotient identifying the two products. The **CITED** ordinary inverse-semigroup tree model identifies coterminal spanning walks there. Hence the triple suffices, even for distinct occurrences of the same edge.

## Limits

**CHECKED.** Keeping only a reduced group word loses the visited subtree. Forgetting the mark conflates the products. The tree is built before canceling excursions.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** No direct use. A differentiated Wilson word counts all marked occurrences with orientation signs. The equivalence identifying reversed marks need not preserve that derivative.
