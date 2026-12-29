---
name: Exclude coefficient valleys by a tilted quadratic minorant
does: Turns a variance budget and scalar inequalities into a sign test for adjacent coefficients after a shift.
use_when: An independence or partition polynomial has tractable tilted moments but inaccessible individual coefficients.
kind: bound
field: Enumerative combinatorics
status: proved
checked: CHECKED by Codex by reducing the coefficient identity to a quadratic in j−k+1. Neither the interval tables nor the Lean development were replayed.
source: https://doi.org/10.5281/zenodo.25652712 §4.2 pp. 9–10 Theorem 4.7, high-rank argument
found: 2026-12-26
---

## Statement

PROVED in the paper's certificate argument. CHECKED sufficient version with explicit inputs. Let \(P=\sum P_j X^j\ne0\) be finite with nonnegative real coefficients and \(c_i=[X^i]P(1+X)\). Fix \(k\ge1,\ s>0,\ v=1/s\). Give \(j\) mass proportional to \(P_j(1+s)^j\). Suppose its mean is \(\mu=k(1+v)\) and variance at most \(V\). Put \(t=j-k+1\),
\[
g_j=\binom j{k-1}(1+s)^{-j},\qquad
q_j=-t^2+(kv^2+k+2)t-k^2v^2
\]
with out-of-range binomials zero. If \(G>0\) satisfies
\(g_j q_j\ge G(V-(j-\mu)^2)\)
on the support and strictly at some support point, then \(c_k>\min(c_{k-1},c_{k+1})\).

## Why it works

CHECKED. The right side has nonnegative expectation. Multiply the left by the unnormalized masses. The tilt cancels and the identities \(t\binom j{k-1}=k\binom jk\), \(t(t-1)\binom j{k-1}=k(k+1)\binom j{k+1}\) give
\[
0<k^2v^2(c_k-c_{k-1})+k(k+1)(c_k-c_{k+1}).
\]
The pointwise comparison can tolerate negative tails. For given inputs use \(V-(j-\mu)^2\) to separate upper from lower bounds on \(G\), testing zero denominators directly.

PROVED application. Encode a catacondensed hexagon system by a block graph, weight its independent sets at \(1+s\), and propagate mean and variance bounds through the branch recursion by total variance. Interval certificates cover ranges of activities and ranks. The argument above is the part converting the moment information to a local shape constraint.

## Limits

A single test does not establish unimodality. Plateaus and uncovered ranks require separate treatment. The paper also constructs a three-arm family where the second-from-top coefficient grows like \(2^k\) but the third is at least of order \(2^{3k}\) with leading coefficient one. Unimodality does not give log-concavity.

## Tried on

- Yang–Mills (2026-12-26), ARGUED, untested. A candidate for positive finite character truncations only. Check signs and whether the desired observable is a neighboring-coefficient contrast before seeking a uniform variance bound. The Wilson log ratio has no such representation here.
- Unimodality of independence polynomials of trees (2026-12-26), ARGUED, open as a transfer. This argument uses the unit shift essentially. Removing it loses the binomial identity for the target coefficients.
