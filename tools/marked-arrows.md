---
name: Enlarging a difference image while retaining a marked arrow
does: Contradicts maximality of a proper subgroup image by composing two labelled correspondences through a single irreducible locus.
use_when: A finite relation has several branches at the diagonal and forgetting the branch loses the obstruction.
kind: rigidity
field: Complex geometry and finite correspondences
status: proved
checked: Reader checked both dominance assertions by dimension and preservation of the label. The production of the translation field and ramification branch was not verified.
source: §11, properness of difference images https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Projective-Space-Bases-of-Lagrangian-Fibrations-September-23-2026/main.pdf (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Projective-Space-Bases-of-Lagrangian-Fibrations-September-23-2026/build/source/sections/11-quotient.tex#L399-L459) | §11, ramification and marked composition https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Projective-Space-Bases-of-Lagrangian-Fibrations-September-23-2026/main.pdf (https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Projective-Space-Bases-of-Lagrangian-Fibrations-September-23-2026/build/source/sections/11-quotient.tex#L588-L804)
found: 2026-12-26
---

## Statement

PROVED · The final composition in the paper has this sufficient form. CHECKED · Let \(A\) be a complex abelian variety of dimension \(n\), and \(R\) a reduced pure \(n\)-dimensional algebraic relation with finite source and target \(s,t:R\to A\), identity section \(i\) and algebraic composition of labelled arrows. Put \(\delta=t-s\). Let \(\nu:Z\to R\) normalize an irreducible component with \(\delta\nu(Z)=D\subsetneq A\) a subgroup. Suppose another component \(R'\) has difference image not contained in \(D\). Assume there is an irreducible closed reduced \(E\subset Z\) such that
\[
\delta\nu(E)=D,\qquad i(s\nu(E))\subset R',
\]
and \(E\) contains \(e_0\) over a nonidentity arrow \(\alpha_0\) of difference zero. Then a component containing \(\alpha_0\) has difference image strictly containing \(D\).

## Why it works

CHECKED · In \(R'\times_{t,A,s\nu} Z\) take **one** component containing the whole graph \(e\mapsto(i(s\nu(e)),e)\). It exists by irreducibility. The diagonal of smooth \(A\) costs at most \(n\) equations, giving dimension at least \(n\). Finite projections force equality and dominance onto both factors. Composition has closed irreducible image of dimension \(n\) by the outer source, hence gives a component. The graph preserves the marked arrow and realizes every difference in \(D\). Dominance onto \(R'\) supplies an outside difference that stays outside after adding an element of \(D\).

PROVED · In the application a connected complementary group \(K\) translates the marked point over a ramification divisor \(L\) with \(K+L=A\). A prime component of \(s^{-1}L\) through it maps onto \(L\). Its \(K\)-saturation is all of \(Z\) by dimension, giving the required \(E\) since differences are invariant.

## Limits

ARGUED · A single composable pair need not retain the old image. Maximality gives a contradiction only after separately showing that dominant difference images cannot contain nonidentity arrows at zero.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, no use seen. Gauge orbit relations generally have positive-dimensional fibers and nonabelian differences. The finite projections driving both dominance statements are absent.
