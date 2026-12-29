---
name: Counting missing moments from zero line sums
does: Force several nonlinear standard monomials on a finite support when multiple marginal contrasts vanish.
use_when: Different local matchings force zero sums on fibres but the point set barely spans its ambient space.
kind: counting
field: Graph reconstruction
status: proved
checked: Codex checked the dimension argument and the two-deck extraction by interpolation. No audit of the global contact case split.
source: https://doi.org/10.5281/zenodo.25276370 §2.2 Lemma 2.1 and §§5.1–5.2 Lemma 5.1, pp. 3, 11–12
found: 2026-12-28
---

## Statement

**PROVED** for one and two contrasts. **CHECKED** for arbitrary rank. Let $P\subset\mathbb R^D$ be finite and affinely spanning. Order monomials by ascending graded lexicographic order. Retain those whose evaluations on $P$ add a dimension to the preceding span. Let $H\subseteq\{1,\ldots,D\}$ and suppose $q\ge1$ independent real arrays on $P$ each sum to zero on every line parallel to every axis in $H$. At least $q$ retained monomials are divisible by $\prod_{i\in H}x_i$, and all divisors of each are retained. In particular for $h=|H|\ge2$,
$$
 |P|-D-1\ \ge\ 2^h-1-h+q-1.
$$

## Why it works

**CHECKED.** Evaluation is onto by point interpolation. The retained monomials are a down-set since any earlier reduction persists upon multiplication. Row-reduce the moments of the $q$ arrays against the retained basis. The moment matrix has rank $q$. A missing coordinate makes the monomial constant along its lines, so each pivot contains all of $H$. Count the nonlinear square-free divisors and the additional pivots.

**PROVED** in the paper the points are vectors of column counts within row classes. A deletion in class $i$ changes only coordinate $i$, making projected counts visibly invariant. To recover profile multiplicities $n_p$ from all row deletions, expand $\sum n_p(1+u)^p$ in multi-index notation. Each selection of $j$ one-rows survives exactly $m-j$ of $m$ deletions. Only the full selection remains, determined by the number of weight-$m$ columns from the other deck.

## Limits

**CHECKED.** The common axes must annihilate the entire contrast space. Distinct contrasts can share a first moment before elimination. On a binary $h$-cube with its alternating sign array and $D=h$, the one-array count is sharp.

## Tried on

- Yang–Mills (2026-12-28) · **ARGUED, untested.** Use as a test of sparse finite rules matching several boundary marginals. It bounds support size only. Discard a proposed gap inference as soon as scaling a signed array preserves all its hypotheses.
- Graph reconstruction conjecture (2026-12-28) · **ARGUED, open.** Look for exchangeable vertex classes with enough independent contrasts to exceed the dimension left by the recovered profiles. A common identification of classes across cards is essential.
