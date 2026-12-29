---
name: Encoding subset colors by one disagreement point
does: Lifts simultaneous homogeneity for colors in a well-ordered set to colors in its power set without changing the domain.
use_when: A tuple carries an entire type or truth table and the available partition principle handles only much smaller colors.
kind: local-to-global
field: Infinitary Ramsey theory
status: proved
checked: Codex verified the separated-block argument, overlap repair and the small-range collection needed for the binary variant.
source: https://hexagonmath.org/pdf/2612.07568v1 §5.2, Lemmas 5.2–5.3, pp. 20–22
found: 2026-12-28
---

## Statement

PROVED in Lemma 5.3. CHECKED abstract form. Let \(q\) be an ordinal and \(Y\) a well-ordered set with a fixed injection \(Y\sqcup\{*\}\hookrightarrow Y\). Suppose every set coloring of finite subsets of \(q\) by \(Y\) has a strictly increasing sequence of length \(\omega\) homogeneous separately at every arity. Then the same holds with colors in \(\mathcal P(Y)\). In a definable-sequence version the implication preserves the permitted definition class if the transformed coloring can be formed as a set and its parameters are allowed. It uses the same sequence returned by the premise.

## Why it works

PROVED. Given \(f\) valued in subsets, at length \(2n>0\) split the sorted tuple into two consecutive \(n\)-blocks. Record \(*\) if their \(f\)-colors agree and otherwise the first member of the symmetric difference. Color unused lengths constantly. On the returned sequence a common disagreement point would make three separated blocks pairwise different in one Boolean coordinate. This is impossible. To compare overlapping tuples, compare both with a third block farther to the right. The empty tuple is automatic. Repeat once to color by sets of sets, using a well-order and an extra-point injection at the new level.

PROVED binary precursor. Suppose the available principle has binary colors, and there is a binary coloring \(b\) of finite subsets of a smaller infinite ordinal \(\lambda\) with no homogeneous **set** of order type \(\omega\). Also assume the colors of definably chosen successive blocks in \(\lambda\) can be collected as a set graph. For a \(\lambda\)-coloring \(f\), encode at distinct lengths the following binary tests, padding on the right:

- Two separated \(n\)-blocks have equal color.
- The set of colors of \(m\) separated \(n\)-blocks has \(b\)-color 1.

Use an injective length assignment at least as long as the tested prefix for every \(m,n>0\). If the equality test fails, the colors of successive disjoint blocks are all distinct. The second family makes their infinite range homogeneous at each arity. Taking its first \(\omega\) members contradicts the choice of \(b\). Agreement on overlapping tuples follows as before.

## Limits

CHECKED. A fixed-arity result with no control of doubled arities cannot be substituted. The power-set step needs homogeneity for the same point, not just a bit saying different. In the binary precursor the range must be collectable even when the input sequence is only definable. The paper uses local small Replacement at the least inaccessible and proves the bad coloring by a Skolem-hull shift. I did not reconstruct that background theory in Lean.

## Tried on

- **Yang–Mills, 2026-12-28. ARGUED · failed as a cutoff selection rule.** At countably many cutoffs give index \(k\) the singleton color \(\{k\}\). There is no infinite sequence even with identical singleton colors. Simultaneous homogeneous thinning of arbitrary truth tables is unavailable. Finite tolerance tests would require a separate compactness argument.
