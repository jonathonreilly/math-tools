---
name: Marker mixtures for reciprocal penalties
does: Represent reciprocal violation counts as positive averages of subcollections of the original tests.
use_when: Normalizing a signed expansion introduces a pointwise denominator that would destroy the test class.
kind: comparison
field: Probability and circuit lower bounds
status: proved
checked: Codex verified the first-arrival law, product closure and correlation bound. The full restriction estimate was not checked.
source: https://arxiv.org/html/2610.17090v1 §9.3.2 on family 112, Lemma 3.1
found: 2026-12-22
---

## Statement

**CITED** mechanism, **CHECKED** abstract version. For a finite list of Boolean tests $C_j(x)$ write $k(x)=\#\{j:C_j(x)=0\}$. Insert $a\ge1$ distinguishable markers into a uniform random permutation of all tests and markers. Let $H$ be the product of the tests preceding the first marker, with empty product one. Then
\[
 (a+k(x))^{-1}=a^{-1}\mathbb E H(x).
\]
Products of these reciprocal factors for any lists, possibly overlapping, use independent permutations and a single conjunction with prefactor $\prod_i a_i^{-1}$. If every test is a clause of width at most $b$, multiplying by another fixed conjunction $G$ of such clauses retains that width. For an integrable real observable $F$ under any fixed input law,
\[
 \left|\mathbb E_x FG\prod_i(a_i+k_i)^{-1}\right|
 \le\left(\prod_i a_i^{-1}\right)\sup_{H'}|\mathbb E_x FH'|
\]
over all such bounded-width conjunctions.

## Why it works

The conjunction survives exactly when the earliest member among the $a$ markers and the $k(x)$ failed tests is a marker. Its probability is $a/(a+k(x))$. The random choice is independent of the input. Take the expectation over the expanded conjunction after integrating over inputs. Independent exponential clocks of rates $a$ for one marker and $w_j$ for tests give the same formula for positive real $a$ and weighted failure sum $\sum_j w_j(1-C_j)$.

## Limits

No cancellation is used inside the mixture. Signed outside coefficients still cost their total variation unless controlled separately. This does not establish a tail estimate for the number of terms.

## Tried on

- Yang–Mills (2026-12-22) — **ARGUED, untested.** A reciprocal count of failed local compatibility tests can be averaged over random subsets while retaining locality of each factor. Reject if the normalization is a signed quantity or a product whose logarithmic losses are extensive.
