---
name: One generic pairing for all high levels
does: Turn a single Laurent pairing outside the radical into simultaneous detection at every sufficiently large primitive level.
use_when: A specialization may create a large radical and the test element must survive uniformly over the choice of root.
kind: rigidity
field: Skein modules and quantum representations
status: proved
checked: CHECKED by Codex for the finite exceptional set and a rational-coefficient cutoff. Handlebody separation is CITED.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/asymptotic-faithfulness.html §§4–5, AX 1.79, AX 1.82 and AX 2.7
found: 2026-12-28
---

## Statement

**PROVED** AX 1.79, stated as a pairing test. Work over \(\mathbb C[A,A^{-1}]\). Let \(v\) be a generic vector and \(y\) a fixed exterior test, with specialized bilinear pairings satisfying \(B_a(v_a,y_a)=P(a)\) for every nonzero parameter \(a\), where \(P=B(v,y)\) is Laurent and nonzero. Then for all sufficiently large integers \(r\), **every** primitive \(4r\)-th root \(a\) gives \(v_a\) outside the left radical. In AX 1.79 take an oriented smooth 3-manifold with smooth injective orientation-preserving map into three-space, a generic parametrized skein in it and a disjoint framed link outside the image. The test is the Kauffman bracket of their union.

## Why it works

**CHECKED**. A nonzero Laurent polynomial has only finitely many nonzero roots. Each root has at most one finite multiplicative order, so discard just those levels. If \(P\) has rational coefficients and exponent span \(d\), a bad level requires \(\varphi(4r)\le d\) by the degree of the cyclotomic polynomial. In particular \(2r>d^2\) suffices. Indeed \(\varphi(p^a)^2/p^a=p^{a-2}(p-1)^2\ge1\) except at \(p^a=2\), where it is \(1/2\). Multiply over primes.

**CITED** AX 1.82. On a standard open handlebody, if all outer brackets vanish identically then all classical \(\mathrm{SL}_2(\mathbb C)\) trace evaluations vanish at \(A=-1\). A nonzero trace can thus select a generic witness indirectly. For a moved vector use the difference with its image.

## Limits

One must produce the same polynomial before varying the level. For complex coefficients there is no degree-only threshold, as \(A-a_0\) can target an arbitrarily high order. Even \(A-1\) tends to zero along primitive roots approaching 1. Eventual nonvanishing supplies no uniform size.

## Tried on

- **ARGUED · Yang–Mills (2026-12-28).** No gap application. A probe remaining nonzero through all cutoffs could still have vanishing norm.
- **ARGUED · Andersen–Masbaum–Ueno conjecture.** Combine with a [pairing block](bracket-block.md) for a family of powers. A threshold depending on the power does not show infinite order at any one level. That interchange is the first test.
