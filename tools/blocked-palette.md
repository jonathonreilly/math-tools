---
name: Missing-color bound under shared blockers
does: Control simultaneous absence from sampled lists when one external choice can veto many internal choices.
use_when: Individual success events are dependent but outside vetoes are independent and have bounded reach.
kind: concentration
field: Randomized coloring
status: proved
checked: CHECKED the product bound and the one-common-blocker obstruction by hand.
source: https://arxiv.org/pdf/2612.37184v1 §7.4, Lemma 27, pp. 44–45
found: 2026-12-28
---

## Statement

PROVED (before the parameter specialization). For a fixed color, $d$ eligible sites include it independently with probability $0<p<1$. Independent outside Bernoulli variables of mean $q$, independent of these choices, each veto the color at a fixed set of $b_u$ sites when active. Put $\lambda=-\ln(1-p)$. Then
$$\Pr(\text{no surviving copy})\le\exp\left(-\lambda d+q\sum_u(e^{\lambda b_u}-1)\right).$$
If $b_u\le B$, $\sum b_u\le Bd$, $\lambda B\le2\epsilon$ and $qB e^{2\epsilon}\le2\epsilon<1$, the bound is at most $e^{-p(1-2\epsilon)d}$. Missing events for different colors are independent if the entire choice arrays are independent by color and eligibility is fixed beforehand.

## Why it works

CHECKED. Condition on the outside indicators $I_u$. The number vetoed is at most $\sum b_u I_u$. Exponentiate the remaining failure probability and factor the outside moment into $\prod(1+q(e^{\lambda b_u}-1))$. Use $e^z-1\le z e^{2\epsilon}$ in range. This is enough to count deficient color unions without assuming independence across sites.

## Limits

A single blocker covering all $d$ gives failure at least $q$, so unlimited multiplicity rules out exponential decay. I did not check the downstream Hall enumeration.

## Tried on

- Yang–Mills mass gap (2026-12-28) — ARGUED. A possible analogy is a shared large-field plaquette spoiling several blocks. Reject if conditional blocker laws lack a product domination or a single defect reaches arbitrarily many blocks. No such domination proved.
