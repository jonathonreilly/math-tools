---
name: Transferring reducedness through finite relation witnesses
does: Exclude nilpotents in a group skein algebra by factoring finite presentations through groups with reduced algebras.
use_when: Every finite fragment of a presentation factors through a better group but no single global embedding is available.
kind: local-to-global
field: Character algebras and topology
status: proved
checked: Codex proved the finite ideal certificate and retract arguments. The closed-surface theorem and topological factorization are imported.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/bullock-przytycki-sikora.html §§2, 6, CA 1.50 and 3.30–32
found: 2026-12-28
---

## Statement

**CITED** criterion in CA 1.50, **CHECKED** here. Write \(S(G)\) for the commutative complex algebra on letters \(X_g\) for \(g\in G\), subject to
\[
 X_1=2,\qquad X_{gh}=X_{hg},\qquad X_g X_h=X_{gh}+X_{gh^{-1}} .
\]
Suppose every homomorphism \(F\to G\) from a finite-rank free group and every finite subset \(R\) of its kernel admit a factorization \(F\to H\to G\) killing \(R\) already in \(H\), with \(S(H)\) reduced. Then \(S(G)\) is reduced. A retract of a group with reduced algebra may serve as \(H\).

## Why it works

**CHECKED.** If a polynomial \(f\) has \(f^m=0\) modulo the ideal for some \(m\ge1\), express \(f^m\) as a finite polynomial combination of defining relations. Give each group element named anywhere in the expression one free generator. Include in \(R\) all multiplication, identity and inverse equalities needed for the finitely many displayed relations, including coincidences of their subscripts. The entire polynomial certificate therefore holds in \(S(H)\), killing \(f\) there by reducedness. Mapping back kills \(f\) in \(S(G)\). A retraction gives a split injection on these covariant algebras.

**PROVED** reduction in §6. For compact oriented surfaces the witnesses go through retracts of closed oriented surface groups. Reducedness of the latter and existence of the factorization are **CITED**. This is where one passes safely from universal traces to functions on characters.

## Limits

Finite generation of a subgroup alone does not guarantee a factorization preserving the chosen relations. An arbitrary quotient of a reduced ring need not be reduced. The assertion does not give quantitative conditioning.

## Tried on

- **ARGUED — Yang–Mills (2026-12-28), no direct gap use.** Trace identities apply to the graph of links. Filling its plaquette cycles to use a manifold fundamental group would falsely impose flatness.
- **ARGUED — nilpotents in three-manifold character rings.** For finitely presented \(G\), applying the hypothesis to all defining relators already exhibits \(G\) as a retract of a good group. A nonzero nilpotent blocks this route.
