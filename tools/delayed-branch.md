---
name: Delayed branching and the three-copy covariance test
does: Move a split by one level at small average cost and convert replica differences to a covariance bound.
use_when: Coincident branching levels spoil a cancellation, while the proposed identity survives a shift.
kind: multiscale
field: Spin glasses
status: proved
checked: Codex checked the single-split estimate, the propagation and both normalized covariance inequalities.
source: https://github.com/openai/math/blob/main/preprints/The-Mezard-Parisi-formula-for-diluted-spin-glasses-September-23-2026/build/sections/decorrelation.tex contractions and averaged depth lemmas via https://arxiv.org/html/2610.17090v1 §9.4.1
found: 2026-12-22
---

## Statement

**PROVED** in a tree setting. **CHECKED** reusable version. For a filtration $\mathscr F_0\subseteq\cdots\subseteq\mathscr F_L$ let $U_{j,t}\in[-1,1]^N$, $1\le j\le s$, be vector martingales on the same path. Use the normalized real dot product $x\cdot y=N^{-1}\sum x_i y_i$ and corresponding norm. For coordinatewise products,
\[
 \frac1L\sum_{t<L}\mathbb E
 \left\|\prod_j U_{j,t}-
 \mathbb E\left[\prod_j U_{j,t+1}\mid\mathscr F_t\right]\right\|^2
 \le s^2/L .
\]
The terms compare independent continuations after the current prefix with sharing one more step before splitting, when $U_{j,t}$ are the corresponding conditional means. Applying common ancestral conditional expectations and coordinatewise multipliers bounded by one preserves this upper bound.

Given a prefix $\mathscr G$, let $X,Y,Z\in[-1,1]^N$ be conditionally iid, with conditional mean $\mu$, covariance $C$ and $v=N^{-2}\mathbb E\operatorname{tr}(C^2)$. For $B\in[-1,1]^N$ conditionally independent of $X$ given $\mathscr G$,
\[
 2v\le\mathbb E(X\cdot Y-X\cdot Z)^2,\quad
 \|(X-\mu)\cdot B\|_{L^2}\le v^{1/4}.
\]

## Why it works

Jensen and a product telescoping sum bound the squared shift by $s\sum_j\mathbb E\|U_{j,t+1}-U_{j,t}\|^2$. Orthogonal increments sum to at most one per child. Delaying several legal splits one at a time costs at most the number of changes times the sum of their individual squared costs, when each shift admits this common-path comparison.

Condition on the prefix and then $X$. The squared difference has conditional mean after averaging $X$ equal to $2\operatorname{tr}[(C+\mu\mu^\top)C]/N^2$. For the second bound the conditional second moment given the prefix and $B$ is $B^\top C B/N^2\le\|C\|_{HS}/N$. Average and take square roots. Thus a scalar three-copy estimate permits replacing each child by a conditional mean against independent bounded multipliers.

## Limits

Averages over depths have denominator $L$ even if some allowed depths are omitted. Converting to an average on a sparse subset costs its inverse density. No estimate at a predetermined depth follows. The source also needs a signed tree identity that becomes stable after moving the split away from old branch levels. That identity is not supplied by the martingale argument.

## Tried on

- Yang–Mills (2026-12-22) — **ARGUED, open.** Reveal nested boundary data and use independent interior draws to test a covariance estimate on some shell. A shared gauge constraint can invalidate conditional independence on the proposed prefix. Test that first. A window with only a bounded number of eligible depths gives no small shift error.
- Spin glass overlap concentration (2026-12-22) — **ARGUED, untested outside the source.** A three-copy identity with uncontrolled negative weights cannot be used to upper-bound the nonnegative square.
