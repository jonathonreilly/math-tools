---
name: Rational descent on a closed support by orbit sums
does: Descends invariant supported K-classes along finite covers even with ramification and connective coefficients.
use_when: Two additive evaluations agree after pullback but individual conjugates need not agree.
kind: local-to-global
field: Algebraic K-theory
status: proved
checked: Codex · Checked the fiber cancellation and the section and stabilizer argument by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Positivity-of-Serres-Intersection-Multiplicity-September-23-2026/paper.pdf §3, supported rational descent and ordinary norm comparison
found: 2026-12-27
---

## Statement

PROVED · Let $A$ be a commutative noetherian $\mathbb Z_{(p)}$-algebra of finite Krull dimension, $J\ni p$ an ideal, $H$ a connective associative algebra over $A$ with central action. Let $T$ be a finite commutative $A$-algebra with a finite group $G$ acting over $A$, surjective on spectra over $A$ and with $G$ transitive on the points of every geometric fiber. Use nonconnective $K$ of perfect modules vanishing under central localization off $V(J)$. Pullback gives
\[
 K^J(H)_{\mathbb Q}\simeq
 (K^J(H\otimes_A^{\mathbf L}T)_{\mathbb Q})^{hG}.
\]
In particular two additive rational-class evaluations on the right-hand algebra with values in a rational vector space, agreeing on pullbacks, agree on $\sum_{g\in G}[g^*P]$ for each supported perfect $P$.

## Why it works

Take the fiber of rational $K$ under inversion of $p$. The rational negative cyclic terms before and after inversion coincide. CITED · Goodwillie and Land–Tamme give truncation and cdh descent for the resulting invariant with coefficients. Taking a second fiber for the open complement recovers actual supported rational $K$ since support disappears on inverting $p$. A locally free cover admits the normalized transfer as a retraction locally. Flatten a dominating component by blowup and induct on the center to get descent for finite surjections (CITED · flattening).

CHECKED · Each nonaugmented Čech term has a section after pulling back the cover. On an integral reduced base, its distinct translates intersect only above a proper closed set. Separate them into a disjoint union, apply the abstract blowup square along that set and induct there. A stabilizer fixes the section as a map over the base, so acts trivially also on pulled-back coefficients. A permuted product thus contributes one copy after rational invariants. Finally $g\mapsto hg$ permutes the entire norm sum even with stabilizers.

## Limits

No equality for an individual twist follows. For the permutation of two coordinates on $\mathbb Q^2$, the projections agree on the diagonal and differ elsewhere. Do not drop connectivity, rationalization, geometric transitivity or $p\in J$. I did not rebuild the cited descent and localization theorems.

## Tried on

- Yang–Mills (2026-12-27) — ARGUED, no direct use. A permutation of twist sectors gives no estimate on the untwisted logarithm. Equality of averages allows a large change at one coordinate.
