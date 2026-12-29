---
name: Hiding a coordinate by one affine shift table
does: Turn any finite table of linear maps into affine maps with a constant coordinate line through each input and cell.
use_when: Two independent readers lose one entry and may choose which entry to omit after seeing the input.
kind: construction
field: Algebraic automata theory
status: proved
checked: CHECKED by Codex — the conditional independence, neighborhood count and affine recovery by hand
source: https://github.com/openai/math/blob/25d68c071b/preprints/Generalized-Star-Height-at-Most-Four-September-25-2026/Generalized-Star-Height-at-Most-Four-September-25-2026.pdf §2, Affine-line constancy and https://github.com/openai/math/blob/25d68c071b/preprints/Generalized-Star-Height-at-Most-Three-September-25-2026/article.pdf §2, Shift table, and §9
found: 2026-12-27
---

## Statement

PROVED. Given nonempty finite $A$ and finite vector space $S$, write $a=|A|,q=|S|$. There exists $\ell\ge1$ depending only on $a,q$ so that **for every** $f:A^\ell\to\operatorname{End}_{\rm lin}(S)$ there is $\beta:A^\ell\to S$ with this property. For every tuple $d$ and $x\in S$ some coordinate $i$ makes
$$b\mapsto x f(d[i\gets b])+\beta(d[i\gets b])$$
constant for all $b\in A$. Take $\ell=1$ for a singleton set or space. Otherwise it suffices that $(1-q^{1-a})^\ell\le 1/[4(1+q(1+\ell a+\ell^2 a^2))]$.

## Why it works

PROVED. Sample independent uniform offsets at cells. Condition on the central offset. Each line then prescribes exactly $a-1$ other offsets, and these sets are disjoint. The bad event for a given input and tuple has probability $(1-q^{1-a})^\ell$. Its variables lie in a radius-one Hamming ball. The dependency degree is at most $D=q(1+\ell a+\ell^2 a^2)$. The finite local lemma with parameter $1/(2(D+1))$ applies.

CHECKED. Distance two must be included and all $q$ input states at each neighbor must be counted. The sufficient inequality follows from $(1-1/(2(D+1)))^D\ge1/2$. After fixing one table of offsets, any composition $G$ of the corrected maps has original linear part $G(x)-G(0)$. This permits checking all replacements of the hidden entry, even when $f$ itself tabulates hypothetical prefix products followed by a later update.

## Limits

The omitted coordinate can depend on both $x$ and $d$. Forcing the same coordinate for all $x$ would force the original linear maps there to agree by subtraction. Two readers still have to identify the same table and cut. Size grows rapidly with the alphabet and state space. I did not verify all regular-expression compilation details.

## Tried on

- Yang–Mills (2026-12-27) · ARGUED · Failed as a direct simplification. A common additive correction cannot flatten a varying linear transfer simultaneously for every boundary state. The algebraic subtraction above is already a falsifier.
- Generalized star height (2026-12-27) · PROVED use in the height-four and height-three manuscripts. ARGUED · If one split is to suffice, test whether the hidden coordinate can be chosen consistently from the information on opposite sides of that split. Open.
