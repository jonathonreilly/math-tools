---
name: Simultaneous cancellation with protected output columns
does: Cancel auxiliary differential pairs while transporting several labelled maps by the same correction matrix.
use_when: New generators occur in pairs and none of the extra labelled transitions enters a paired target from the retained sources or paired sources.
kind: comparison
field: Bordered Floer homology
status: proved
checked: Codex reconstructed the triangular elimination and chain contraction over F₂. Geometric realization and higher module operations were not checked.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/bordered-floer-pairing.html §5, BV 2.77 conditions on empty and single-chord counts, applied in §§6–7
found: 2026-12-28
---

## Statement

**CHECKED** linear core of the **PROVED** comparison BV 2.77. Over \(\mathbb F_2\) use row vectors with a finite complex split into basis blocks \(U,V,W\). Let \(d^2=0\), let \(V,W\) be indexed by the same finite ordered set, and let \(M=d_{VW}\) be upper unitriangular. Write \(\phi=d_{UW}M^{-1}\). The complex retracts onto \(U\) with differential
\[
 d'=d_{UU}+\phi d_{VU}.
\]
For any family \(B_c\) with \((B_c)_{UW}=(B_c)_{VW}=0\), its compressed maps under this retraction are \((B_c)_{UU}+\phi(B_c)_{VU}\). If \(dB_c=B_cd\), the compressed maps commute with \(d'\). No such identity is assumed for a bare count matrix.

## Why it works

**CHECKED.** Include \(u\) as \(i(u)=(u,u\phi,0)\). In \(i(u)d\) the \(W\) entry cancels. Applying \(d\) again shows its \(V\) entry is its \(U\) entry times \(\phi\). Thus \(i(U)\) is a subcomplex. Its complementary subcomplex is \(V\oplus d(V)\) since \(d(V)\) projects isomorphically onto \(W\). Contract it by sending \(d(v)\) to \(v\) and \(v\) to zero. The resulting projection to \(U\) on a vector with zero \(W\) component simply reads its \(U\) component. This proves both formulas.

**CITED** application. In the nice, provincially admissible diagrams of positive boundary genus one needs an opposite cap, occupied-arc compatibility and actual rigidity counts. A strictly increasing real weight on off-diagonal paired arrows gives the ordering. The protected columns for proper chords are the two zero hypotheses of BV 2.77.

## Limits

A nonzero \(W\) output generally projects with an extra correction. Compression need not preserve compositions on the nose. Matching one-chord data in an arbitrary complex does not imply equivalence of higher operations. Unitriangularity alone supplies no uniform inverse norm.

## Tried on

- **CHECKED — Yang–Mills (2026-12-28), failed as a norm argument.** Already the real bidiagonal pivot \(I-S\) for the forward shift on \(n\) sites has inverse row-sum norm \(n\). A useful elimination of internal states would need quantitative decay along the pivot order.
