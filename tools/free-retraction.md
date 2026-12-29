---
name: Transferring duals through a free retraction
does: Obtain both duals of every module endofunctor from one-sided object duality on the acting 2-category.
use_when: The module admits free and forgetful functors but the counit splits only up to a summand of a transformation.
kind: construction
field: Fusion 2-categories
status: proved
checked: Codex traced the two retractions in the embedded proof and checked the splitting under full faithfulness, without verifying dual transfer
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/fusion-2-category-classification.html §§2, 4, FC 4.4, embedded proof of exists_dualPairs_linearEnd
found: 2026-12-28
---

## Statement

PROVED. Over an algebraically closed field of characteristic zero, let $\mathcal C$ be a linear monoidal 2-category with left and right adjoints for all 1-morphisms and every object occurring on the left in a dual pair. For its action on a linear left module 2-category $\mathcal A$, require finite semisimple hom-categories, adjoints, finite direct sums, split separable monads and finitely many simple objects up to equivalence. Use dual pairs with evaluation, coevaluation and invertible triangle cells as in the paper, with no additional relation on those cells.

Take linear module 2-functors $F:\mathcal C\to\mathcal A$, $U:\mathcal A\to\mathcal C$ from and to the regular module. Require module transformations $s:1_{\mathcal A}\to FU$, $t:FU\to1_{\mathcal A}$ each admitting both adjoints, and modifications
$$1_{1_{\mathcal A}}\xrightarrow{i}t s\xrightarrow{p}1_{1_{\mathcal A}},\qquad p i=1.$$
Require a unit $u:1_{\mathcal C}\to UF$ making $F\dashv U$ a biadjunction with counit $t$. Then every linear module endofunctor of $\mathcal A$ has both duals for composition.

## Why it works

For an endofunctor $Y$, put $a=YF(\mathbf1)$, $x=U(a)$ and let $R_x$ be right tensoring by $x$. At the unit, $s_a,t_a$ compare $a$ with $F(x)$. Lift them to transformations between $YF$ and $FR_x$ using the regular module. The identity of $YF$ is a retract of their composite. Precompose with $U$ and insert the splitting of $Y$ through $YFU$ to obtain maps $Y\to FR_xU\to Y$ whose composite contains $1_Y$ as a retract.

CHECKED. Once evaluation on transformations at the unit is fully faithful, lift the inclusion and projection by fullness. Their composite evaluates to the identity, hence equals it by faithfulness. Whiskering preserves this splitting and composing retractions keeps it split. This explains why one can work on the single object $x$.

CITED. The embedded proof uses duality of $x$ and the adjunction to construct a dual for $FR_xU$, then transfers it through the displayed summand in the finite semisimple setting. I did not verify those lemmas, full faithfulness of evaluation or the final conversion to duals on the other side.

## Limits

This is a splitting of **2-cells** in the endofunctor 2-category. A splitting on a Grothendieck group or an objectwise dimension identity is insufficient. Existence of a connected dual for a chosen module is an additional result (FC 6.7).

## Tried on

- Yang–Mills mass gap (2026-12-28) · ARGUED. No direct use. A truncation of a Wilson transfer operator to a finite set of representations does not supply these module modifications. Even if they existed, dualizability alone has no length scale.
