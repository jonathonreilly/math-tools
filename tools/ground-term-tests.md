---
name: External witnesses in a sequence of rational tests
does: Decide integer solvability relative to a rational-solvability oracle using a recursive theory and a predicate required only on generated ring elements.
use_when: An existential filter is sound on a ring as a whole but allows false positives on isolated rationals.
kind: logic
field: Model theory and computability
status: proved
checked: Codex checked the variable scopes, compactness construction and the two termination cases. The arithmetic soundness theorem is separate.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Hilberts-tenth-problem-over-the-rational-numbers-October-6-2026/main.pdf §§2.3–2.4, 2.7, finite tests and compactness
found: 2026-12-26
---

## Statement

**PROVED** Let \(T\) be an effectively enumerable first-order theory of unital rings with possible extra ring-valued functions, true in an expansion of \(\mathbb Z\). Let \(\Phi\) be a positive existential ring formula over \(\mathbb Q\) true of all integers in \(\mathbb Q\). Fix an ambient expansion of ordinary arithmetic including \(\mathbb Q\). Assume for each input integral polynomial \(f\) that if a model of \(T\) embeds as a unital subring of the rational sort in any elementary extension of that expansion, every element of its image satisfies ambient \(\Phi\), and it contains a zero of \(f\), then \(f\) has an integer zero. The embedding need only preserve the underlying ring. Under those hypotheses integer solvability Turing-reduces to rational polynomial solvability.

## Why it works

Skolemize \(T\) with new constants \(a_j\) and \(f(a)=0\). Enumerate ground terms with a rational variable per term. Impose the ordinary ring operations, congruence for all functions on equal input tuples, every universal ground instance, and \(\Phi\) on every term value. The extra witnesses of \(\Phi\) and the inverses used for inequations are rational variables **outside** the term system. Each finite prefix becomes finitely many polynomial queries by disjunctive normal form, \(gy=1\) for \(g\ne0\), and sums of squares over \(\mathbb Q\).

**CHECKED** If all prefixes pass, adjoin constants naming their term values to the elementary diagram of the ambient structure. Every finite part is satisfiable by one prefix. By compactness the constants admit a simultaneous interpretation. Their values form a subring, function congruence makes the added operations well defined, and every tuple in the ring is represented by terms. The assumed soundness now applies. Conversely an integer solution gives compatible Skolem choices for all prefixes. Dovetail integer search with a search for a failed prefix using the oracle.

## Limits

There is no computed bound on the length of the first failed prefix. The construction provides neither an existential definition of \(\mathbb Z\) nor a single equivalent rational polynomial. Requiring \(\Phi\) on its own witnesses can destroy completeness. The hard soundness input here uses [one common error](common-error-height.md), [coarsened valuations](pole-coarsening.md) and [two local comparisons](conjugate-index.md).

## Tried on

- **ARGUED** Yang–Mills (2026-12-26), no use seen. Finite tests require a separate theorem excluding spurious limiting models. For undecidability over other number fields the fast test is whether an unrestricted auxiliary inverse must itself pass the ring predicate.
