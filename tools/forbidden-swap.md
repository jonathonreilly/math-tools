---
name: Exponential mixing by reversible tail exchange
does: Turns an entropy gap for minimal forbidden words into exponential absolute regularity.
use_when: Two valid histories may be spliced unless a long constraint crosses the cut.
kind: decay-and-gaps
field: Symbolic dynamics
status: proved
checked: Codex checked the successful-cut involution and disjoint-interval summation
source: https://arxiv.org/pdf/2612.37343 Theorem B p. 2 and §2 Lemmas 2.1–2.7, Theorem 2.8 pp. 4–12
found: 2026-12-29
---

## Statement

PROVED. Let \(\Sigma\) be a two-sided subshift on a finite alphabet with entropy \(h>0\) and unique measure \(\mu\) of maximal entropy, ergodic for every positive power of the shift. Let \(L_k\) be its length \(k\) words and \(F_k\) the absent words whose proper contiguous subwords all occur. If for all \(k\ge1\)
\[
e^{hk}\le |L_k|\le C e^{hk},\qquad |F_k|\le D e^{(h-\eta)k}
\]
with positive constants, then the total variation distance between the joint law of the past through 0 and future from \(n\) and the product of the two marginals is at most \(C'e^{-c n}\).

## Why it works

PROVED · why the product is the unique entropy maximizer for every simultaneous shift power. Each marginal maximizes entropy and equals \(\mu\) by averaging over translates and using total ergodicity. In a uniform mixture of \(k\) distinct ergodic maximizing joinings, a long two-sided cylinder recovers the component label up to vanishing conditional entropy. The word bound leaves at most \(2\log C\) entropy above the linear term, so \(\log k\le2\log C\). Shifting only the first sequence permutes these finitely many joinings. A power fixes each one. Averaging that power on the first factor gives independence.

PROVED. For two independent sequences try exchanging tails after a matching symbol. Fixed legal exchanges preserve the product law by approximating with uniform finite words. The probability of coinciding on a block of length \(k\) is at least \(C^{-1}e^{-hk}\). A forbidden crossing spoiling that match costs at most a constant times \(e^{-hk}\sum_{\ell>k}\ell e^{-\eta\ell}\), counting the match twice. Thus legal cuts have some probability \(p>0\).

CHECKED. Scan multiples of a large \(m\) from zero. On mismatch advance one grid step. On an illegal splice jump to the first grid site at or beyond the earliest right endpoint of a forbidden witness. A successful swap before \(n\) leaves every earlier failure certificate intact and its own inverse legal. The selected-cut events are therefore invariant under their respective swaps. With identity on failure this couples joint and product laws.

PROVED. Except for an exponentially small event, at least \(p/2\) of the grid sites pass the length-\(m\) test, by the entropy argument of Lemma 2.4. Failure then forces disjoint long witness intervals totaling at least \(pn/8\) by alternating a minimal cover. Counting words on disjoint intervals costs \(K e^{-\delta\sum |I|}\) by Lemma 2.5. CHECKED. Reserve half the exponent for length. The remaining sum is at most \(\exp(n\sum_{\ell>m}\ell e^{-\delta\ell/2})\), absorbed for large fixed \(m\).

## Limits

ARGUED. Total ergodicity excludes periodic obstructions. Constants depend on the subshift, including the short-test deviation rate. I did not independently check Lemma 2.4 or the billiard coding.

## Tried on

- ARGUED · Yang–Mills (2026-12-29), failed for literal matching. Nonatomic slices agree with probability zero. Coarse cells may match, but splicing two different boundaries changes the joint weight. The [four-slab test](slab-switch-product.md) averages the cost of that ratio over the two periodic histories.
