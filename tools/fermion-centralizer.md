---
name: Detecting a minimal extension by one fermion
does: Certify nondegeneracy and the exact dimension of an extension by testing double braiding with one object.
use_when: All new simple objects carry the same nontrivial charge under a transparent fermion of the old category.
kind: rigidity
field: Braided fusion categories
status: proved
checked: CHECKED by Codex. Derived both centralizers, checked the scalar projector inverse and isolated the coherence input.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/jfr-minimal-extensions.html — §4, HN 1.7–11 and §§5–6 for the subsequent classification
found: 2026-12-28
---

## Statement

PROVED (HN 1.8, 1.11). Let $C$ be a braided fusion category over $\mathbb C$ whose Müger centre (objects with identity double braiding against everything) is equivalent to super vector spaces. Its simples there are $1,f$, with $f^2\simeq1$ and self-braiding $-1$. Embed $C$ by a fully faithful additive linear braided tensor functor into a braided fusion category $M$. Identify it with its replete image. Assume some simple lies outside $C$ and every outside simple $x$ satisfies
$$c_{x,f}c_{f,x}=-1_{f\otimes x}.$$
Then $M$ is nondegenerate, the centralizer of $C$ in $M$ is precisely $\langle 1,f\rangle$, and $\dim M=2\dim C$ in fusion-category dimension. This is minimal.

## Why it works

CHECKED. An outside simple fails the test against $f$, so any simple centralizing $C$ already lies inside and is $1$ or $f$. Conversely both centralize $C$. One outside simple excludes $f$ from the centre of $M$. Use the CITED dimension product formula for a fusion subcategory and its centralizer in a nondegenerate ambient category.

For building a candidate, §4 cuts products down by even and odd projectors. CHECKED. If the two bracketing idempotents satisfy $PQP=\tau P,\ QPQ=\tau Q$ with $\tau\ne0$, then $Q:\mathrm{im}\,P\to\mathrm{im}\,Q$ has inverse $\tau^{-1}P$ there. A common rescaling with $\lambda^2\tau=1$ normalizes both switches.

## Limits

This inverse does not prove the pentagon or hexagons. HN 1.9 uses additional crossing identities and $\mu^2=\lambda k$ for braiding. I did not check construction of the charged truncation or the phase classification. Requiring only one odd object while admitting other outside simples leaves the centralizer argument incomplete.

## Tried on

- Yang–Mills (2026-12-28) · ARGUED. No direct gap use. The SU(2) central sign is trivial on all integer spins, which can carry independent excitations. Even a categorical test that excludes transparent objects supplies no decay rate.
