---
name: Preserving a centered ideal by recording possible members
does: Lift a labeling of positive sets through a forcing covered by few centered families.
use_when: A name has too many possible realizations but the positive sets of possible members can be labeled in the ground model.
kind: logic
field: Set theory
status: proved
checked: CHECKED by Codex — checked the antichain bound, the number of records and the extra witness needed below the given condition
source: https://github.com/Javilop/erdos-739-chromatic-interpolation/blob/a3692615b178b2be3c3b1d5be5432f0297bf8f57/paper.pdf §3 Lemma 6 p. 3
found: 2026-12-26
---

## Statement

PROVED. Suppose $\mu$ is infinite and $\kappa=\mu^+=2^\mu$. Let $I$ be a proper ideal on $\kappa$ containing all sets of size $<\kappa$ and closed under unions of fewer than $\kappa$ sets. Assume a labeling of $I$-positive sets by $\kappa$ labels such that each finite nonempty same-label intersection is positive. Let the forcing be $\bigcup_{i<\mu} F_i$, each $F_i$ centered (every finite subset has a common extension). In the extension $\kappa=|\mu|^+$ and $J=\{Y:\exists B\in I,\ Y\subseteq B\}$ has all the same properties, including such a labeling. Here $|\mu|$ is computed in the extension.

## Why it works

PROVED. Antichains have size below $\kappa$, preserving regularity and the cardinal $\kappa$. Every intermediate ground ordinal already had size $\mu$. Decide a length $<\kappa$ and take a deciding maximal antichain for each old null cover in a sequence of that length. Regularity bounds the number of candidate covers by $<\kappa$ so their ground union is null. Small sets are bounded and hence covered.

Record for each name $\dot X$ the labels or null markers of
$$ A_i(\dot X)=\{\alpha<\kappa:\exists q\in F_i,\ q\Vdash\alpha\in\dot X\}. $$
There are at most $\kappa^\mu=(2^\mu)^\mu=\kappa$ records. In the extension choose a ground name for each set.

CHECKED. If $p$ forces positive sets with the same record to have intersection inside an old null $B$, fix those names and $B$ by strengthening. The possible members of the first name below $p$ are positive. Split them by witnessing center. Some center $i$ gives a positive set and a condition $q_0\in F_i$ below $p$. In this coordinate the entire record class is positive with a common old label. Pick a point outside $B$ in the intersection of the $A_i$. The membership witnesses need not extend $p$. Include $q_0$ in the finite centered family to obtain an extension that does.

## Limits

ARGUED. The chain condition alone gives no such amalgamation. Pairwise compatibility does not guarantee a simultaneous extension. If $\kappa^\mu>\kappa$ the record count may fail. This verifies a local preservation argument only. The paper's global relative consistency theorem uses a huge cardinal, collapse projections and a Radin extension.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED. No use seen. The finite intersections are qualitative and have no uniform positive mass bound.
- Galvin's interpolation under GCH (2026-12-26) · ARGUED, open. This helps transport a witness but does not produce one from cardinal arithmetic.
