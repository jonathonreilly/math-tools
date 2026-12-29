---
name: Reading a diagonal homotopy fibre in degree zero
does: Compute the derived fibre of a bisimplicial diagonal from one ordinary fibre by testing outer changes of degree.
use_when: Scanning or realization hides a simple fibre, and the rows admit lifting.
kind: local-to-global
field: Simplicial homotopy theory
status: proved
checked: CHECKED by Codex. Verified the degree-zero comparison and constructed a failure with only row fibrations.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/invertible-tft-madsen-tillmann.html — §4, HL 1.72, 1.74, 1.77 and §5, HL 2.60
found: 2026-12-28
---

## Statement

PROVED in outline. Let $p:E\to B$ be a map of simplicial objects in simplicial sets. Each inner map $p_a$ must be a Kan fibration. For every outer operator $\alpha:[a']\to[a]$ of $\Delta$ and every vertex $b$ in $B_a$, require
$$p_a^{-1}(b)\longrightarrow p_{a'}^{-1}(B(\alpha)b)$$
to be a weak homotopy equivalence. Then $\mathrm{diag}\,p$ is sharp. For every simplex of the diagonal base, inclusion of the fibre at each vertex into the pullback over the simplex is a weak equivalence. In particular for $b\in (B_0)_0$, the strict inner fibre $p_0^{-1}(b)$ maps by outer degeneracies to a model of the homotopy fibre over $b$ by a weak equivalence. One may use any commuting replacement of source and target by weakly equivalent Kan complexes and the path-space homotopy fibre there.

## Why it works

CITED. HL 1.74 compares a row fibration pulled over a simplex to a product with a vertex fibre. The change-of-degree tests transport the comparison before passage to the diagonal. Sharpness supplies the derived pullback. CHECKED. Form the outer diagram of inner fibres over the successive total degeneracies of $b$. Its diagonal is the strict diagonal fibre degree by degree. The constant diagram on the zeroth fibre maps to it by a rowwise weak equivalence, so the bisimplicial diagonal lemma finishes this comparison.

## Limits

I did not rederive sharpness or the scanning theorem. One cannot simply restrict an arbitrary weak equivalence along a diagonal. For a counterexample to dropping the fibre tests, take $B=*$ and outer simplicial circle $E=\Delta[1]/\partial\Delta[1]$ discrete in the inner direction. Rows are Kan, yet the zeroth fibre is a point and the diagonal is a circle.

## Tried on

- Yang–Mills (2026-12-28) · ARGUED. No direct use seen. Weak equivalences can identify gauge homotopy types while leaving the transfer spectrum uncontrolled.
