---
name: Erasing representative choices by stellar subdivision
does: Converts local subdivision invariance into independence of label conventions and bounds accumulated error for approximate moves.
use_when: Auxiliary choices live on edges or higher faces and disappear when those faces are replaced.
kind: local-to-global
field: Four-dimensional state sums
status: proved
checked: Codex proved the finite replacement lemma and the error estimate by hand. The categorical move identities were not replayed.
source: https://github.com/formal-math-library/quantum-topology/blob/4934c65b02a1a91fbdcd7ddc4a69bfd1e335ccbf/wiki/papers/douglas-reutter-fusion-2-categories.html §§5–6, DW 3.7–3.8 and 4.4, 4.8
found: 2026-12-28
---

## Statement

**PROVED** use in DW 4.4. For a spherical prefusion 2-category over an algebraically closed field of characteristic zero, the state sum on oriented singular combinatorial four-manifolds is unchanged under oriented bistellar equivalence and change of simplicial skeleton (simple representatives). The local (3,3) identity needs only the indicated pivotal structure. The stronger hypotheses enter later.

**CHECKED** transferable version. Let $K$ be a finite simplicial complex. A value in a metric space depends on choices on faces of positive dimension. Prescribe a common rule for assigning the data on newly created faces. Suppose for either starting convention and all resulting mixed conventions, starring an original edge $e$ with a fresh vertex retains the data of surviving faces and changes the value by at most $\epsilon_e$. Then the distance between the two initial values is at most $2\sum_{e\in K^{(1)}}\epsilon_e$, summing edges only. In particular exact moves imply independence. The new data must be common once the data on their proper positive-dimensional subfaces agree, with no dependence on deleted choices.

## Why it works

Star each original edge once in the same order for both conventions. A star deletes precisely the faces containing that edge and replaces its star by the new vertex joined to the boundary of the edge and its link. Every other original edge survives until its turn. No deleted original edge reappears. At the end every positive-dimensional face is new. Applying the common rule by dimension makes the final choices identical. Apply the triangle inequality down both paths.

**CITED** the paper derives the move identities by reordering contractions of three 10j symbols into evaluations on two equal pastings. Cancellation gives the next move, and spherical balancing and nonzero dimension give the last. Transposition invariance handles vertex orders. The abstract error estimate above is my extension.

## Limits

For subface-dependent labels the stated rule requires consistency of retained data under later stars. Global dependencies, marks at old vertices or a move rule valid only with a single global convention need separate proofs. The argument assumes the stars can be realized by allowed moves in the class considered.

## Tried on

- Yang–Mills (2026-12-28) — **ARGUED, failed for a uniform per-edge error.** In four dimensions the number of edges grows like the fourth power of inverse spacing at fixed volume. Test a single matched coarse and fine patch with fixed boundary fields. A nonvanishing error per patch makes the absolute sum useless. A viable variant would have to cancel the common bulk before charging the errors.
