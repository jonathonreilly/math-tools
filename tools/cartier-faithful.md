---
name: Faithful bundles from the universal Cartier character
does: Convert a finite commutative gerbe to a multiplicative gerbe over the dual and push its twisted bundle back.
use_when: Individual characters miss inertia or fail to exist over the base.
kind: construction
field: Algebraic geometry
status: proved
checked: CHECKED by hand, faithfulness after arbitrary base change and the rank cost
source: https://arxiv.org/pdf/2612.35676v1 p. 5 Example 2.10 and p. 20 Theorem 7.3
found: 2026-12-26
---

## Statement

PROVED ([Theorem 7.3](https://arxiv.org/pdf/2612.35676v1#page=20)). Let \(S\) be a scheme with an ample invertible sheaf, \(G/S\) commutative finite locally free and \(\mathcal X\) a gerbe banded by \(G\) for the flat topology. Then \(\mathcal X\) has a vector bundle with faithful inertia, is a global quotient and has the resolution property (finite type quasi-coherent sheaves admit vector bundle surjections).

## Why it works

Take \(T=G^\vee\), the scheme representing characters of \(G\). Over \(T\) push the band out by the universal \(u:G_T\to\mathbb G_m\), obtaining \(g:\mathcal X_T\to\mathcal Y\). Locally in constant rank \(d\), the class of \(\mathcal Y\) is killed by \(d\). The finite map preserves ampleness under pullback here. CITED (Gabber and the twisted bundle criterion) gives a positive rank weight-one bundle \(V\) on \(\mathcal Y\). Push \(g^*V\) down along \(\mathcal X_T\to\mathcal X\). CITED quotient and resolution criteria finish.

CHECKED by hand. For every test scheme \(B\) with an object, an automorphism \(h\in G(B)\) acts on the pulled-back module over \(T_B\) by the unit \(u(h)\). Restriction of scalars along a finite map detects the identity of module maps. Local positive rank forces \(u(h)=1\) as a function, so Cartier biduality gives \(h=1\). This also detects infinitesimal inertia. Rank \(r\) costs \(dr\). No replay of the cited existence or stack criteria.

## Limits

Keep the whole dual scheme, including nilpotents. One geometric character can even be trivial. The argument needs the multiplicative gerbe to admit the twisted bundle. No degree bound for that input follows here.

## Tried on

- Grothendieck's Brauer representability question (2026-12-26) — PROVED application in §§7.2–7.5. Use the gerbe of lifts of an abelian torsor through multiplication by \(2n\), then a CITED finite flat slicing theorem, to make the torsor divisible after a base cover.
- Yang–Mills (2026-12-26) — ARGUED no direct use. Even full detection of electric characters gives no bound inside the trivial character.
