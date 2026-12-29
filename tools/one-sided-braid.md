---
name: Protecting an end letter under one-sided braid words
does: Certify that a word acts nontrivially even with arbitrary higher-index letters of either sign.
use_when: A chosen extremal generator occurs in one direction only and all remaining moves preserve a free factor.
kind: rigidity
field: Braid groups
status: proved
checked: CHECKED by Codex via a free-product normal form. The handle reduction trichotomy is CITED.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/artin-braid-presentation.html §7, AT 2.9 and AT 2.11–12
found: 2026-12-28
---

## Statement

**CITED** AT 2.11, used for **PROVED** faithfulness in §7. On the free group on \(x_0,\dots,x_{n-1}\) let \(s_i\) send \(x_i\) to \(x_i x_{i+1}x_i^{-1}\), \(x_{i+1}\) to \(x_i\), and fix the rest, \(0\le i<n-1\). If a word contains \(s_i\), contains no \(s_i^{-1}\), and all other letters have larger indices, then its action is nonidentity. The sign-reversed case follows by inversion.

## Why it works

**CHECKED**. Put \(a=x_i,b=x_{i+1}\), \(H=\langle x_{i+1},\dots,x_{n-1}\rangle\). Track \(a\) in \(\langle a\rangle*H\). Higher letters fix \(a\) and act by automorphisms on \(H\). After the first \(s_i\) the word starts with the syllable \(a\), ends with \(a^{-1}\), and has at least one intervening nontrivial \(H\)-syllable. Higher letters preserve this property.

Under another \(s_i\), every \(a^m\) syllable becomes \(ab^m a^{-1}\) and every nonidentity \(H\)-syllable \(h\) becomes a nonidentity word \(h'\) in \(K=\langle a,x_{i+2},\dots,x_{n-1}\rangle\). Between successive \(b\)-powers one now has \(a^{-1}h'a\ne1\) in \(K\). Normal form in \(K*\langle b\rangle\) prevents cancellation through these separators. The outer letters remain protected, which restores the induction in the original splitting.

## Limits

The hypothesis is about an exhibited word. To deduce faithfulness for arbitrary braids one needs the separate result that every nontrivial braid or its inverse admits such a representative. The proof of handle reduction is omitted in §7. No bound on reduced length follows.

## Tried on

- **ARGUED · Yang–Mills (2026-12-28).** No direct use. Protection in a free word does not imply a quantitative lower bound on its distance to identity under SU(2) evaluation.
