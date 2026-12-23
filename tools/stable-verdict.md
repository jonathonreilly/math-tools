---
name: A finite verdict independent of the supplied size bound
does: Certify an infinite family of increasingly accurate tests by running only through the first guaranteed accurate scale.
use_when: Equivalent descriptions of different complexity must give identical yes or no answers even near a threshold.
kind: computation-to-proof
field: Complexity theory
status: proved
checked: CHECKED by Codex for the full quantifier order and sharp geometric slack.
source: [131 · discrepancy sets and finite test lemma](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000131-black-box-hypothesis-false/tex/tests.tex#L9-L53)
found: 2026-12-22
---

## Statement

**PROVED** in the dyadic discrepancy setting. For a fixed object $g$ let $p(g)$ be a real number, $p_j(g)$ fixed approximations indexed from $j_0$, and suppose some supplied $i\ge j_0$ guarantees $|p_j(g)-p(g)|\le 2^{-j}$ for every $j\ge i$. For fixed $\theta$, define acceptance by $p_j(g)\le\theta-3\cdot2^{-j}$ for **all** $j\ge j_0$. It suffices to test $j_0,\dots,i$. Acceptance implies $p(g)\le\theta$. Every valid upper bound $i$ gives the same verdict, provided $j_0$ and the tests depend only on the object.

## Why it works

**CHECKED.** Passing at $i$ implies $p\le\theta-2\cdot2^{-i}$. Therefore $p_j\le\theta-2\cdot2^{-i}+2^{-j}\le\theta-3\cdot2^{-j}$ for $j>i$. If successive errors shrink by a factor at most $r<1$, a slack multiplier $c$ works by this argument exactly when $c-1\ge r(c+1)$. Taking errors at the two opposite extremes shows sharpness for this information. The source uses fixed sampling lists whose discrepancies are small on circuits up to size $2^j$. **CITED** explicit efficient lists there require an additional hardness hypothesis. The numerical implication needs only the deterministic errors.

## Limits

This builds a sufficient predicate. Even $p<\theta$ may be rejected by an early test. The starting scale may not be reset when a larger description arrives. Estimates valid merely along an unknown subsequence cannot certify the tail. It gives no error bound of its own.

## Tried on

- **ARGUED · Yang–Mills (2026-12-22), open.** Use for a deterministic hierarchy of enclosures of the same pressure difference, with a proved geometric tail after a size-dependent scale. Reject immediately if refinements change the underlying physical quantity or if only a formal asymptotic series is available. It would impose a stronger test than the infinitely-often condition in S1b.
