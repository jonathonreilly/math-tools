---
name: Joint fiber partitions for consistent evaluation
does: Makes labels equivariant under output shears and compatible with projections of a product domain.
use_when: Separate answers to polynomial tests might be mutually inconsistent or depend on unused question metadata.
kind: construction
field: Hardness of approximation
status: proved
checked: Codex checked coordinate uniqueness, pullback, shear and quotient fibers by hand
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Perfect-completeness-for-2-to-1-games-September-23-2026/paper.pdf §3.2–3.4, canonical questions, folding and evaluation
found: 2026-12-26
---

## Statement

**PROVED.** Use distinct formal slots even for repeated question IDs. Each slot is a bit with its variable ID or a satisfying triple of a three-literal clause on distinct variables, with its question data. A triple domain projects onto every pair of coordinates. For a joint binary array $M$ of functions on the product, make a key from the question side, the retained slots with their indices and data, and the **unordered** nonempty fibers on the reduced domain. Drop unused slots. Replace a used triple by its bit with the corresponding ID if the whole array depends there only on that bit, uniformly in all other inputs. Keep every other used triple. A label is one part. Its restored answer is the attained joint output there.

Pulling back by selected triple-to-bit projections preserves the reduced key on a given side. A bijective recoding of the attained outputs also preserves it and transforms every restored answer by that recoding. In particular, over $\mathbb F_2$ add to one row a constant plus any sum of products of unchanged displayed rows, provided these terms belong to its allowed function space. A quotient by a line in one output block induces a surjection of the original parts onto coarser parts with fibers of size at most two, using the full domain to identify the parts.

## Why it works

**CHECKED.** Dependence on either of two different single bits would force constancy for that slot by pair surjectivity. The equality relation of joint outputs detects every such dependence. Surjectivity of the other projections reflects the same tests. A shear is an involution fixing its arguments, hence the same part restores the forced shifted value. Evaluation at any one representative makes all displayed pair products of a block $y$ agree with $yy^T$, of rank at most one. In the tree, leaf spaces contain all functions and parent spaces sum the spans of products within each child, so constants propagate the permitted products upwards. A quotient coset has just two outputs before intersecting with the attained set.

## Limits

The two sides can have distinct keys. Sharing applies within a side. One cannot replace formal slots by common IDs, choose separate parts for each row, or use a shear depending on an undisplayed representative. Surjectivity of the selected coordinates is essential. I did not verify the entire reduction.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct use. This enforces consistency of local answers without controlling their probabilities.
- Unique Games Conjecture (2026-12-26) — ARGUED, untested. Check whether the quotient remains injective on every attained set. A single attained pair differing by the discarded vector defeats this direct route to permutation constraints.
