---
name: Ordered leave-one-out bets with two wealth caps
does: Combine two one-sided product rules into a bounded randomized test with exact rejection probability at zero means.
use_when: Signed summands obstruct taking a pointwise minimum of two candidate coefficient lists.
kind: construction
field: Mathematical statistics
status: proved
checked: Codex checked the endpoint products, switch ordering and mean identity by hand.
source: https://arxiv.org/pdf/2612.40567#page=8 Eqs. (11)–(15), Lemma 5 and Theorem 6, pp. 8–9
found: 2026-12-26
---

## Statement

**PROVED.** For \(n\ge1,\ a,b>0,\ -a\le c_i\le b\), put \(P(t)=\prod_i(1+tc_i)\) and let \(P_{-i}\) omit factor \(i\). Set
\[
 A_i=\int_0^{1/a}P_{-i}(t)\,dt,\quad
 B_i=\int_{-1/b}^0P_{-i}(t)\,dt,\qquad
 F(\alpha)=\alpha+\sum_i c_i\min(\alpha A_i,(1-\alpha)B_i).
\]
Then \(F\) is continuous nondecreasing from zero to one on \([0,1]\). Reject with probability \(F(\alpha)\) using independent randomization. Under independent inputs of individual means at most zero the rejection probability is at most \(\alpha\), with equality when all means are zero.

## Why it works

**CHECKED.** Integrate \(P'\) to get \(1+\sum c_i A_i=P(1/a)\ge0\) and \(1-\sum c_i B_i=P(-1/b)\ge0\). Since all factors are nonnegative, removing a larger \(c_i\) decreases \(A_i\) and increases \(B_i\). Thus indices choosing \(A_i\) form an upper segment in payoff order. Between breakpoints, if that segment contains only nonnegative payoffs, the derivative is at least the all-\(B\) slope. Otherwise its complement has negative payoffs and the derivative is at least the all-\(A\) slope. Continuity handles ties. Each selected coefficient omits its own input, giving the expectation claim.

## Limits

Permuting correlated observations does not produce independence. It suffices instead that each conditional mean given all the others be nonpositive. Integrate the polynomials exactly or use Gauss–Legendre with \(\lceil n/2\rceil\) points on each interval. Admissibility and asymptotic efficiency are outside this check.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, untested for diagnostic sampling only. Separate independent gauge configurations would be needed to test the sign of a bounded observable in this way. Consecutive correlated samples fail the expectation argument. A test at fixed cutoff does not certify a gap.
