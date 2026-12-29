---
name: Contracting a bar complex with a one-sided splitting
does: Produce a complex annihilated by an entire family of tests using a different natural retraction for each test.
use_when: A map into a direct sum splits only after applying individual boundary functors.
kind: construction
field: Categorified knot invariants
status: proved
checked: CHECKED by Codex by writing the cofaces and contracting homotopy explicitly
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/categorified-jones-wenzl.html §§4–5, CI 3.20–26, especially CI 3.26
found: 2026-12-28
---

## Statement

PROVED for turnbacks in the dotted tangle category over a commutative ring. CHECKED abstract form. In an additive category let \(F=\bigoplus_{i\in I}F_i\) be a finite sum of additive endofunctors with natural maps \(u_i:1\to F_i\). Put \(u=(u_i)\). For each test functor \(C_i\) to an additive category assume a **natural** map \(r_i:C_i F_i\to C_i\) with \(r_i C_i u_i=1\). For every object \(X\), take \(P_{-m}=F^m X,\ m\ge0\), zero elsewhere, with falling differential
\[
 d_m=\sum_{j=0}^m(-1)^j F^j u_{F^{m-j}X}.
\]
Then \(d_{m+1}d_m=0\) and each \(C_i P\) is contractible. There is no need for a splitting before testing.

## Why it works

CHECKED. Naturality pairs the two orders of inserting copies of \(u\) with opposite signs. Set \(R_i=r_i\circ C_i(\mathrm{pr}_i)\). On \(C_i F^m X\) take \(h_m=(R_i)_{F^{m-1}X}\) for \(m>0\), with \(h_0=0\). In \(h_{m+1}C_i d_m\) the first insertion retracts to the identity. Sliding \(R_i\) past each other insertion gives \(-C_i d_{m-1} h_m\) in total.

In CI 3.26 the summands are top turnbacks, \(u_i\) saddles. Stacking the matching cap splits off a circle and supplies the retraction. Reflect the construction for cups. The comparison in §4 uses absorption from opposite sides. If stacking \(P,Q\) discards all nonidentity terms of either factor up to homotopy, \(P\otimes Q\) identifies the two.

## Limits

Pointwise splittings need not commute with the inner cofaces. The general lemma proves the tested contraction only. Two-sided absorption requires control of the total complex. The tangle relations, shifts and CITED full-twist cone estimate were not replayed. Even finite \(I\) permits \(|I|^m\) summands in degree \(-m\).

## Tried on

- Yang–Mills (2026-12-28), ARGUED, failed as a suppression mechanism. Pairing unwanted sectors by homotopy can kill a supertrace. On a two-term identity complex the ordinary trace of the identity is twice the common dimension even though the complex contracts. Wilson needs an ordinary positive trace.
- Coloured link homology (2026-12-28), PROVED in CI 3.26 for the one-sided constructions. For new diagram categories the first test is a natural cap retraction over the proposed coefficient ring, including in small characteristic.
