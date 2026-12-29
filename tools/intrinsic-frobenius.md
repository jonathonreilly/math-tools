---
name: Simultaneous inversion on the generated affine line
does: Reduces the existence of an automorphism inverting two marked affine generators to a Frobenius congruence on their own multiplier group.
use_when: A test for reflection or chirality in a large ambient field may miss symmetries of the generated subgroup.
kind: rigidity
field: Finite groups and abstract polytopes
status: proved
checked: CHECKED by the reader, generation by a single translation orbit and both directions of the conjugacy test.
source: https://arxiv.org/pdf/2612.40429 pp. 5–8 and 10, Lemmas 3.3–3.4, Thms. 4.1 and 5.1
found: 2026-12-26
---

## Statement

**PROVED** Write \((u,g)\) for the map \(z\mapsto gz+u\) of a finite field of characteristic \(p\). For \(\alpha\ne0,1,-1\) put \(x=(1,\alpha),\ y=(0,-\alpha^{-1})\), \(K=\mathbb F_p[\alpha]\), \(H=\langle\alpha,-1\rangle\), \(d=|H|\). Then
\[
 \langle x,y\rangle=K\rtimes H,\qquad
 (\exists f\in\operatorname{Aut}(K\rtimes H): f(x)=x^{-1},\ f(y)=y^{-1})
 \iff (\exists j\ge0:\ p^j\equiv-1\bmod d).
\]
This includes characteristic two. Every affine pair with both orders at least three, product of order two and trivial intersection of its cyclic subgroups reduces to this form by conjugation.

**CITED** Lemma 2.2 supplies the interpretation of the inversion test for regularity of the associated oriented polyhedron.

## Why it works

**CHECKED** Projecting the involution fixes the product of the multipliers. Move the second fixed point to zero. Shared fixed points would give two subgroups of a cyclic group of scalars with a common nonidentity element, since the squares of the two multipliers are inverse and nontrivial. Rescale the first translation to one. Now \(xy(yx)^{-1}\) translates by \(1+\alpha^{-1}\ne0\). Its conjugates by powers of \(x\) span \(K\) additively. This proves generation directly.

The translation group is the unique Sylow \(p\)-subgroup. Simultaneous inversion therefore conjugates multiplication by \(\alpha\) to multiplication by \(\alpha^{-1}\) by a prime-field linear map. Their minimal polynomials agree, so these scalars are Frobenius conjugates. The same Frobenius fixes and inverts \(-1\), hence inverts all of \(H\). Conversely \(z\mapsto-\alpha^{-1} z^{p^j}\) on \(K\) conjugates both generators as required.

## Limits

**CHECKED** In \(\mathbb F_{p^4}\) with \(p\) odd and \(\alpha\) of order \(p+1\), the ambient order-two Frobenius fixes \(\alpha\). On the generated field of degree two, the first Frobenius inverts it. The ambient involution test fails here. I did not check the isomorphism counts.

## Tried on

- **ARGUED** Yang–Mills (2026-12-26) — No direct use seen. This decides a symmetry of finite marked groups. It gives no estimate on the size or multiplicity of low-energy states.
