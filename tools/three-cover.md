---
name: A three-set intersection bound for subadditive lower tails
does: Control the probability that a random half-set loses most of a subadditive value using only a singleton bound.
use_when: Item effects are small but standard additive or marginal concentration arguments do not apply.
kind: concentration
field: Extremal set theory and fair division
status: proved
checked: I verified the reduction and gave a separate shifting and random-walk proof of the cited intersection estimate.
source: https://arxiv.org/pdf/2612.35816v1 Appendix B, PDF pp. 29–30, Lemmas 3 and 10
found: 2026-12-26
---

## Statement

**PROVED, with a CITED extremal estimate.** Let \(M\) be finite and \(f:2^M\to[0,\infty)\) monotone, subadditive under union, with \(f(\varnothing)=0\) and \(f(\{i\})\le\delta\) for every item. For a subset \(R\) formed by independent fair coins and every integer \(t\ge1\),
\[
 \Pr\!\left(f(R)<\frac{f(M)-(t-1)\delta}{3}\right)
 \le ((\sqrt5-1)/2)^t .
\]

## Why it works

**PROVED.** Complement all bad sets. Any three resulting sets, repetitions allowed, must intersect in at least \(t\) places. Otherwise three bad sets together with at most \(t-1\) extra items would cover \(M\) for total cost strictly below \(f(M)\).

**CHECKED · independent proof of the CITED input.** Order the \(m\) items. Shift sets left from \(j\) to \(i<j\) whenever \(j\) is present, \(i\) absent and the new set was missing. This simultaneous operation preserves size and the three-way property. Indeed a bad new triple must have lost common \(j\) without gaining common \(i\). An unchanged member containing \(j\) but missing \(i\) therefore had its swapped twin originally present. Replace that member in the preimage triple by the twin. Now \(j\) is missing there and \(i\) is absent from a moved member's preimage, giving an old bad triple. Repeating terminates by the decreasing sum of indices.

In a shifted family each member \(A\) must have some prefix of length \(j\) with \(j-3|[j]\setminus A|\ge t\). Otherwise distribute the positions \(t,\ldots,m\) cyclically among three sets. In every prefix each set has at most as many positions as \(M\setminus A\), by the assumed strict inequality. Pad each to size \(|M\setminus A|\) with rightmost unused positions in that set. At prefix \(j\) the new count is the maximum of its old count and \(|M\setminus A|-(m-j)\). The three complements are therefore left shifts of \(A\) but intersect in at most \(t-1\) positions.

A fair random set gives a walk \(S_j\) with increments \(+1,-2\). For \(s=(1+\sqrt5)/2\), \((s+s^{-2})/2=1\). Stop the mean-one martingale \(s^{S_j}\) on hitting \(t\) or at \(m\). The hitting probability is at most \(s^{-t}\).

## Limits

**CHECKED.** The set must be uniform for this counting proof. For correlated all-or-nothing sampling, additive unit weights and \(t=m\), failure has probability one half. Three can be replaced in the cover argument by a different arity only with the corresponding intersection estimate.

## Tried on

- **ARGUED · Yang–Mills (2026-12-26).** Possible random support diagnostic only. Test subadditivity first. Two pieces that complete a winding loop can have zero gain separately and positive gain together. That choice fails.
- **PROVED · Maximin share approximation (2026-12-26).** The source uses the bound for the value of a fractional packing after randomly dividing items.
