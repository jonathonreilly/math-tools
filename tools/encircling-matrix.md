---
name: Splitting a tensor factor by encircling loops
does: Invert a square matrix of partial traces on a subcategory to factor every simple uniquely.
use_when: Monodromy is accessible on a small closed list of labels inside a larger braided category.
kind: algebraic
field: Braided fusion categories
status: proved
checked: Codex checked exclusion of transparent rows and the Hom-space proof of uniqueness
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/eno-solvable-fusion.html §7, Proposition EF 2.26, using EF 2.18 and EF 2.25
found: 2026-12-28
---

## Statement

PROVED (split case with nonzero trace denominators). Let $C$ be a braided fusion category over a field $k$ with scalar endomorphisms of simples. Fix representatives $X_i$ and duals with evaluation and coevaluation satisfying the snake identities in both directions. Let $K$ be a full replete fusion subcategory closed under summands. Put $K'=\{W:c_{X,W}c_{W,X}=1\ \forall X\in K\}$.

Use the same right partial trace on the last leg throughout. Write $d_i=\operatorname{tr}_R(1_{X_i})\ne0$ and
$$m_{vi}1_{X_v}=\operatorname{ptr}_{X_i}(c_{X_i,X_v}c_{X_v,X_i}).$$
If $(m_{vi}/d_i)_{v,i\in\operatorname{Irr}K}$ is invertible over $k$, then $(Y,W)\mapsto Y\otimes W$ exhibits $C$ as the Deligne product of $K$ and $K'$. In particular every simple occurs for exactly one pair of simple classes.

## Why it works

CHECKED. A simple of the intersection has the all-ones row, as does the unit. Thus only the unit survives in the intersection. By rigidity the Hom between $Y\otimes W$ and $Y'\otimes W'$ is the Hom from $Y'^\vee\otimes Y$ to $W'\otimes W^*$ with suitable dual conventions. Only copies of the unit can contribute, giving dimension $\delta_{YY'}\delta_{WW'}$ for simple inputs. Semisimplicity gives simplicity and uniqueness.

CITED. Existence takes more than distinct rows. The encircling decomposition EF 2.18 uses invertibility on the closed family to produce the pair for each ambient simple. EF 2.25 assembles the product. I did not rederive EF 2.18.

## Limits

The test concerns double braiding. A symmetric category gives rank one on every nonempty list. Do not infer a quantitative estimate from a nonzero determinant.

## Tried on

- Yang–Mills mass gap (2026-12-28) · CHECKED. Failed for ordinary Wilson representation labels. In the symmetric category of group representations the two swaps cancel even on the trivial and fundamental labels, so the corresponding two rows coincide. A finite spin truncation also loses tensor closure.
