---
name: Affine correction from two overlapping predictions
does: Certify an update across an unread interval from partial predictions without cancellation in the monoid.
use_when: A prefix and a suffix can verify different parts of a proposed product and a wrong prediction must still define one update.
kind: algebraic
field: Finite monoids
status: proved
checked: CHECKED by Codex — the two-witness argument and the count of ambiguous branches by hand
source: https://github.com/openai/math/blob/25d68c071b/preprints/Finite-Monoid-Computations-and-a-Uniform-Generalized-Star-Height-Bound-September-25-2026/Finite-Monoid-Computations-and-a-Uniform-Generalized-Star-Height-Bound-September-25-2026.pdf §2, Prediction trial, and §6, Bad histories
found: 2026-12-27
---

## Statement

PROVED. Let a finite monoid $M$ act linearly on the right of a finite vector space $U$. List all $(x_j,y_j)\in U^2$, $1\le j\le J=|U|^2$. For actual factors $d_1,\dots,d_{J+1}$ and predictions $p_i$ in $M$ let $T=\prod d_i,T_*=\prod p_i$ in order. Admit $j$ if $x_jT_*=y_j$, $d_i=p_i$ for every $i<j$, and $\prod_{i>j} d_i=\prod_{i>j} p_i$. A single shift $\beta$, determined by these two tuples, satisfies $y_j=x_jT+\beta$ for every admitted $j$. A perfect prediction admits a witness for each input.

## Why it works

CHECKED. Two admitted indices $h<j$ force agreement through $h$ by the latter test and on the suffix product after $h$ by the former. Thus $T=T_*$. Use zero shift in that case. Otherwise there is at most one condition, so take its residual or zero. Subtraction of the corrected output at zero recovers the linear part, also after composing deterministic affine maps.

PROVED. To handle many possible histories, let $R=|M|^{J+1}$. Allocate a common trial to every set of $R$ leaves of a finite decision tree, assigning all possible predictions across that set. Once actual tuples are fixed independently of the guessed leaf, fewer than $R$ leaves can miss on every trial. At a true-path node call a wrong branch viable if its prescribed continuation ends at such a leaf. Viable departures at different nodes lie in disjoint subtrees. Thus a path with at least $R$ decision nodes has one with no viable wrong branch.

## Limits

An eligible pair does not certify all factors. The shift must use ideal eligibility even when a decoder fails. The history trick may cost a trial per $R$-subset and needs the real history to survive if uniqueness is used. I did not audit the full marker schedule.

## Tried on

- Yang–Mills (2026-12-27) · ARGUED · No direct use. Guessed products of finitely many labels cannot recover a continuous holonomy and its Haar weight without an additional uniform error estimate.
