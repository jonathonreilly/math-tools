---
name: Lifting representability from cores with one arrow test
does: Decide enriched representability by checking the object core and one comparison of arrow cores.
use_when: A generic object classifies objects up to equivalence but noninvertible morphisms remain in doubt.
kind: logic
field: Higher category theory
status: proved
checked: Codex checked the mapping-space fibre comparison assuming enriched Yoneda and arrow powers.
source: https://hexagonmath.org/2612.09432v1 §2 Recovering a generic model, lines 373–426
found: 2026-12-29
---

## Statement

**PROVED.** Use the paper's unstructured case. Fix the universe of categories under consideration, allowing a larger ambient universe for functor categories. Let F be a functor of \((\infty,2)\)-categories from the category of ∞-categories in that universe to itself, preserving the enrichment. Suppose A and \(a\in F(A)\) give natural equivalences
\(\mathrm{Fun}(A,E)^\simeq\to F(E)^\simeq,\ f\mapsto F(f)a\)
for every E, with superscript denoting the maximal subgroupoid. The induced enriched comparison is an equivalence iff for every E the canonical map
\[
 F(\mathrm{Fun}([1],E))^\simeq\longrightarrow
 \mathrm{Fun}([1],F(E))^\simeq
\]
is an equivalence. Here [1] has two objects and one generating arrow. The same argument works in a category of structures with these pointwise powers.

## Why it works

**CHECKED.** Apply the object equivalence at the arrow category. Currying identifies the represented side with the core of arrows of the represented value. Naturality for both evaluations and the arrow between them makes the square commute. Take homotopy fibres over pairs of objects to recover all mapping spaces. Essential surjectivity was already given. Conversely a representable preserves the power.

## Limits

**CITED.** Enriched Yoneda supplies the coherent comparison. In the paper the existence of a core representative uses accessibility and preservation of small limits. I did not check its general universe enlargement, directed variants or localization theorem. Comparing only isomorphism classes loses the required fibres.

## Tried on

- Yang–Mills (2026-12-29) — ARGUED · No concrete analytic application seen. This establishes representability, with no metric estimate on the recovered maps.
