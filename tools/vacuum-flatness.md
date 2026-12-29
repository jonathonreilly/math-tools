---
name: Flatness from a vacuum evaluation on ordered words
does: Certify formal flatness and a classical basis by testing ordered lifts on one vector in a torsion-free module.
use_when: Relations reorder edge observables but uniqueness of the normal form is unknown.
kind: algebraic
field: Combinatorial quantisation
status: proved
checked: CHECKED by Codex by successive division on the representation side. Graph representation construction was not rebuilt.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/ags-combinatorial-quantisation.html §§4–5, AF 6.33, AF 6.35–36
found: 2026-12-28
---

## Statement

**PROVED** AF 6.33 uses a half-edge representation and evaluation to quantise a graph. **CHECKED** sufficient version. Write \(R=k[[h]]\) for a field \(k\). Let \(A\) be an \(h\)-adically separated complete unital \(R\)-algebra, with elements \(b_i\) spanning the vector space \(A/hA\) after reduction. Suppose \(A\) acts \(R\)-linearly on an \(h\)-torsion-free module \(V\) and there are \(v\in V\) and a linear map \(V/hV\to k^X\) sending the residues of \(b_iv\) to independent functions \(f_i\). Then every element has a unique series
\[
\sum_{m\ge0}h^m\sum_i c_{mi}b_i,\qquad c_{mi}\in k
\]
with finite support at each order. Thus \(A\) is torsion-free and flat over \(R\). If the reductions of products evaluate as pointwise products and the unit as 1, \(A/hA\) identifies as an algebra with the span of the \(f_i\).

## Why it works

**CHECKED**. Successively lift modulo \(h\), writing each remainder as \(h\) times some element. For uniqueness apply a zero series to \(v\), divide by the first candidate nonzero power of \(h\) **in \(V\)**, then reduce. Independence excludes that coefficient. One can first factor off the power in the convergent series in \(A\), so no completeness of \(V\) is needed. Flatness follows over the discrete valuation ring. When \(X=G^E\) for a finite edge set, products of independent single-edge functions are independent by fixing all but one coordinate in succession. This is what makes the graph test manageable.

## Limits

Existence of the representation satisfying all exchange relations is essential. Checking independent classical images without a torsion-free target misses \(R/(h^2)\). The first commutator still needs a separate calculation, involving the two ordered ends of each edge and the first variation of the braiding in AF 6.31. No specialization at a numerical coupling follows.

## Tried on

- **ARGUED · Yang–Mills (2026-12-28).** Possibly useful for formal loop relations, with independent coordinates before gauge reduction. Stop if the proposed basis already violates a trace identity on two edges. No estimate of the box defect follows from formal independence.
