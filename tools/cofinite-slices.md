---
name: Removing moving exceptions from rational slices
does: Promote an injective field map to an isomorphism by fixing one coordinate after obtaining identities of functions.
use_when: Each slice agrees away from finitely many points, but no point is known to work for every slice.
kind: rigidity
field: Birational reconstruction
status: proved
checked: CHECKED by Codex by raising to a common Frobenius power before evaluation and by checking the exceptional sets. The valuation correspondence was not replayed.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Reconstruction-of-Function-Fields-from-Mod-ell-Milnor-K-Theory-October-5-2026/mod-ell-bogomolov-pop.pdf (§7, transported addition and alignment of constants) https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Reconstruction-of-Function-Fields-from-Mod-ell-Milnor-K-Theory-October-5-2026/build/sections/07-field.tex#L79-L355
found: 2026-12-26
---

## Statement

**PROVED** The surjectivity step of constant alignment has this form. Let \(k,l\) be algebraically closed fields, \(\chi:k\hookrightarrow l\) a field embedding and \(B:\mathbb P^1(k)\to\mathbb P^1(l)\) a set bijection. Suppose \(F(X,Y)\) is rational over \(l\), or in positive characteristic \(p\) a \(p^a\)-th root of a rational function, and
\[
 F(X,B(b))=X+\chi(b)
\]
for all but finitely many \(b\in k\), each time for all but finitely many \(X\in l\) with exceptions allowed to depend on \(b\). Then \(\chi\) is onto, and cofinitely \(\chi=h\circ B\) with \(h\) projective linear composed, in characteristic \(p\), with an integral power of Frobenius allowing inverse powers.

## Why it works

Raise to a common power \(q=p^a\) or 1. Write \(F^q=N/D\). For each good \(b\), clear denominators. The identity of polynomials in \(X\) follows from its cofinite validity. Choose \(X_0\) with \(D(X_0,Y)\) not identically zero. Only finitely many additional \(b\)'s give \(D(X_0,B(b))=0\). Thus \(h(Y)=F(X_0,Y)-X_0\) agrees at \(B(b)\) with \(\chi(b)\) cofinitely, even if \(X_0\) was originally exceptional for every slice.

Factor out inseparability from \(h^q\). A separating rational function of degree greater than one has multiple points in a general fibre and cannot be injective on a cofinite set. Hence the separating degree is one. The image of \(\chi\) is cofinite. Any missing element would give an infinite disjoint additive coset.

## Limits

A uniform algebraic expression in both variables is essential. Arbitrarily chosen slice functions cannot supply one \(h\). In the paper a single exceptional divisor above a smooth point reads all functions of a finite tuple because each has nonzero differential there. Transporting additive triples yields the required rational expression up to inseparability. No topological continuity of \(B\) is assumed.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26), no direct use. The exceptional sets of a mesh-dependent inequality cannot be removed by polynomial identity without an exact algebraic relation common to the meshes.
