---
name: Forcing curve defect by a missing adjugate coefficient
does: Convert stationarity of a permanent coefficient into quadratic codimension by measuring a plane curve's normalization defect.
use_when: One diagonal slice of a linear pencil has distinct roots and differentiation selects a balanced monomial.
kind: algebraic
field: Algebraic geometry and complexity
status: proved
checked: CHECKED by Codex for complementary exponents, conductor direction, boundary rank and dimension arithmetic. Severi and specialization inputs not independently established.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-cubic-lower-bound-for-border-determinantal-complexity-of-the-permanent-September-24-2026/A-cubic-lower-bound-for-border-determinantal-complexity-of-the-permanent-September-24-2026.pdf §§4–7, adjugate generation, conductor length, gradient codimension and smooth section.
found: 2026-12-26
---

## Statement

PROVED · Over \(K=\overline{\mathbb F}_2\), take \(k\ge2\), \(D\) diagonal with distinct entries, \(q=\lfloor(k-1)/3\rfloor,\ c=k-1-2q,\ T=\binom{q+2}2\). Let \(G_D(X)=[s^qt^q]\operatorname{per}(X+sI+tD)\). For \(M=sI+tD+uX\), \(C=V(\det M)\subset\mathbb P^2\), let \(Z\subset C\) be defined by **all** adjugate entries. The curve is reduced, and
\[
 \nabla G_D(X)=0\ \Longrightarrow\
 T\le\operatorname{length} Z\le\delta(C),\qquad
 \dim V(\nabla G_D)\le k^2+k-T ,
\]
where \(\delta(C)\) is the length of the normalization sheaf modulo \(\mathcal O_C\). For \(k\ge128\) some complex diagonal and a linear section of dimension \(\lfloor k^2/100\rfloor\) yield a degree \(k-2q\) form with smooth projective hypersurface.

## Why it works

PROVED · Project to \([t:u]\). Monicity gives a finite flat projection and the distinct fiber at \([1:0]\) gives generic separability. The base-span of adjugate entries is already their twisted ideal after pushforward because multiplication by \(s\) acts by \(-(tD+uX)\). The kernel of the trace map from constant matrix bundles to this image contains the commutator image from \(\mathcal O(-1)^{k^2}\). At the distinct fiber the diagonal cofactors give rank \(k\), the off-diagonal commutators rank \(k^2-k\). Thus the quotient of kernel by commutators is torsion. Vanishing of \(H^1(\mathcal O(-1))\), of \(H^1\) on torsion and of \(H^2\) on the base gives surjectivity on sections. No degree \(k-1\) form vanishes on the whole curve except zero. Thus all forms of that degree vanishing on \(Z\) are linear combinations of the entries.

CHECKED · In characteristic two permanent equals determinant. Differentiate entrywise to kill \([s^qt^qu^c]\) of each cofactor, without dividing by a degree. If a degree \(q\) form vanishes on \(Z\), multiply by \(s^{q-i}t^{q-j}u^{c-l}\) for each \(i+j+l=q\). All exponents are nonnegative. Extraction gives its \(ijl\) coefficient as zero. This injects degree \(q\) forms into sections on \(Z\).

PROVED · Locally over a base DVR \(S\), \(B=S[y]/\det(yI+A)\) has normalization \(R\). The cokernel \(L\) of \(yI+A\) is a rank-one lattice in the generic algebra. Its evaluation ideal is the adjugate ideal, by lifting annihilating rows and multiplying by the adjugate before reducing. A generic linear combination of generators generates \(RL\) at every branch, by avoiding finitely many proper subspaces over \(K\). Rescale to \(B\subset L'\subset R\). Every conductor element multiplies \(L'\) into \(B\) and evaluates at 1 to itself. Hence the conductor is contained in the adjugate ideal. The top remainder coefficient pairs \(B\) perfectly with itself by an antitriangular matrix. Restricting \(R^\vee\) gives the conductor, so dual elementary divisors give conductor colength \(\operatorname{length}(R/B)\). Sum over fibers.

The CITED Severi bound on integral components gives curve dimension at most \(k(k+3)/2-T\), including reducibles via \(\delta=p_a-\sum g_i+\#\text{components}-1\). Add at most \(k(k-1)/2\) by the [framed row argument](framed-row.md). Projectivize the raw integral gradient equations to transfer the bound by upper semicontinuity, then take a general complex section.

## Limits

The coefficient multiplier in [permanent-selector](permanent-selector.md) cannot be reduced modulo two. Point counts discard nonreduced lengths. The transfer is existential and does not furnish a particular complex section. The dimension bound is weak for small \(k\).

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no direct use. An algebraic codimension of exact collisions supplies no quantitative lower bound on nearly coincident transfer eigenvalues. A simple diagonal pencil can have arbitrarily small nonzero spacing.
