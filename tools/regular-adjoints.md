---
name: Detecting multifusion from adjoints of the regular module
does: Adjunction data for the regular module alone force finiteness, semisimplicity and rigidity.
use_when: A tensor category is presented by an action and checking full dualizability directly is hard.
kind: rigidity
field: Higher Morita theory
status: proved
checked: Codex checked the unused full-dualizability hypothesis in the displayed Lean term and the handedness of the module
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/freed-teleman-gapped-boundary.html §§2–4, ET 7.19 and its proof annotation, citing ET 5.27–28
found: 2026-12-28
---

## Statement

PROVED. Let $C$ be an essentially small $\mathbb C$-linear monoidal category with finite colimits and tensor product bilinear and right exact in each variable. Work in the Morita 3-category of such categories, bimodule categories with the corresponding finite-colimit and linear structure, right exact module functors and module transformations. Use the convention that an arrow from $A$ to $B$ carries a left $B$-action.

Then $C$ is multifusion if and only if its regular left module $M:\mathrm{Vect}_{fd}\to C$ is 2-dualizable. Here the left action on $C$ is tensor multiplication and the other is tensoring by finite-dimensional vector spaces. For sufficiency it is enough that $M$ have a right adjoint with unit and counit each admitting left and right adjoints. Multifusion means finite semisimple abelian and rigid with bilinear tensor, without a simplicity requirement on the unit.

## Why it works

CITED. ET 5.27 identifies the unit and counit at a generator for the adjoint with the unit and multiplication of $C$. Adjoints to these maps supply the finite semisimple structure and duals. In the forward direction separability in characteristic zero supplies the adjoints by ET 5.28.

CHECKED. In the displayed converse of ET 7.19 the proof term discards the entire witness of full dualizability and applies the criterion to the regular module alone. Restricting ET 5.28 to the regular-module conclusion gives the other direction. This extraction does not use the cobordism hypothesis.

## Limits

I checked this logical reduction, not the algebraic generator lemma. The regular right module used in the boundary theory uses the other convention. A nonzero boundary condition by itself does not supply the adjunctions.

## Tried on

- Yang–Mills mass gap (2026-12-28) · ARGUED. No direct use. The regular representation category of SU(2) has infinitely many distinct simples, already ruling out these conclusions for the untruncated labels. A topological boundary in three dimensions gives no four-dimensional energy estimate.
