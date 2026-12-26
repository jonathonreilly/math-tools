---
name: Choosing integer phases against all future continuations
does: Selects one infinite sequence that avoids small projections in every finite truncation even with nonunique witnesses.
use_when: Future truncations change a fixed point but differences between witnesses with a common prefix are controlled.
kind: multiscale
field: Nonlinear wave equations
status: proved
checked: Codex checked the separation constants and order of the quantifiers
source: https://hexagonmath.org/2612.08078v1 §7, comparison lemma and finite selection proposition
found: 2026-12-26
---

## Statement

**PROVED** for the return counts. **CHECKED** abstract form. In chronological order choose one integer from $M_m+1$ consecutive options at stage $m$, with $M_m\ge1$. At most $M_m$ tests end there. A test may be present only in some truncations. For fixed earlier choices, each later continuation, cutoff and admissible solution retaining that test gives an angle $x$ with score $|\cos x|$. Suppose the test has a common $\theta$, $0<\eta\le1/2$, and $0\le\epsilon<\eta$ such that
$$|\sin(2d\theta)|\ge2\eta\quad(1\le d\le M_m),\qquad
|\cos x_2-\cos(x_1+2d\theta)|\le\epsilon$$
for any two witnesses with current choices differing by $d>0$ in that order. Then one infinite sequence makes every present score at least $\eta/2$ for every such witness. It also suffices to impose the error bound on the absolute values of the two cosines.

## Why it works

**CHECKED.** Delete a choice if even one future witness is bad. Two deletions for one test give $2\eta\le|\sin(2d\theta)|\le|\cos x_1|+|\cos(x_1+2d\theta)|<\eta+\epsilon$, impossible. Select the least remaining integer. Comparing arbitrary witnesses avoids a continuous choice of fixed point. In the paper a return count changes two half-passages, producing the factor two.

## Limits

**ARGUED.** Existence of clipped solutions for each finite problem is separate. No conclusion follows from estimates for just one preferred solution. The long-time comparison, removal of clipping, infinite wave limit and distinct formalized construction have not been replayed.

## Tried on

- **Yang–Mills (2026-12-26), open only as a selection device.** Take several candidate physical sides on one construction. First exhibit a uniform bound on how many sides a bad channel can spoil, including all later meshes. Positive transfer eigenvalues have no oscillatory phase, so the sine estimate itself fails. An averaging substitute is needed.
