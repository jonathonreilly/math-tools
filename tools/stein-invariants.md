---
name: Reynolds projection through a Stein fiber product
does: Commute holomorphic invariants with arbitrary analytic base change on a Stein quotient chart.
use_when: A quotient has a reductive presentation but the new base may be nonflat or nonreduced.
kind: algebraic
field: Complex analytic geometry
status: proved
checked: CHECKED by hand, projected closed relation ideal and base change substitution
source: https://arxiv.org/pdf/2612.35767v1 Lemma 4.8 and Proposition 4.9, pp. 13–14
found: 2026-12-26
---

## Statement

PROVED ([Lemma 4.8](https://arxiv.org/pdf/2612.35767v1#page=13)). Let \(X\to S\leftarrow Y\) be holomorphic maps of Stein spaces. Let a complex reductive group \(G\) act holomorphically on \(Y\) over \(S\) and trivially on \(X,S\). With the Fréchet topologies and completed projective tensor product balanced by the **closed** span of the base relations,
\[
 \mathcal O(X\times_S Y)^G \cong
 \mathcal O(X)\widehat\otimes_{\mathcal O(S)}\mathcal O(Y)^G .
\]
Consequently a quotient locally presented by these Stein charts with \(\mathcal O(S)\cong\mathcal O(Y)^G\) on Stein opens retains this description after arbitrary analytic base change.

## Why it works

CITED Stein product and extension theorems identify functions on the product with the completed tensor product and give surjectivity onto the closed fiber product. The differences \(p^*s-q^*s\) generate the diagonal pullback ideal locally. A closed ideal theorem identifies its global sections with the closed span of the balancing relations. Average over a maximal compact subgroup. CHECKED the average is \(1\widehat\otimes R_Y\), sends each relation to the same relation with the second factor averaged, and fixes each invariant in the kernel. Continuity supplies both inclusions after closure. Average a lift for surjectivity. Substituting \(\mathcal O(S)\) in the second factor recovers \(\mathcal O(X)\).

## Limits

Using only pointwise vanishing loses nonreduced structure. I did not reprove the Stein ideal theorem, compact-to-complex invariance or the global algebraization theorem.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED no direct use. Exact base change for holomorphic functions gives no bound on an integrated real Wilson density.
