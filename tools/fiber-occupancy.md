---
name: Occupancy after direction-dependent deletion
does: Recover the size of a sampled conditional fiber by comparing a new probability law to a frozen positive majorant.
use_when: Pruning a branching construction changes its normalization and some labels can disappear entirely.
kind: counting
field: Restriction theory
status: proved
checked: CHECKED by Codex by summing the exceptional probabilities with finite constants
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Endpoint-pointwise-convergence-for-the-Schrodinger-equation-in-higher-dimensions-September-24-2026/paper.pdf §3 restricted path law, especially the occupancy identity
found: 2026-12-22
---

## Statement

**PROVED** (finite version of the lower-bound argument, with an explicit upper test). Let $Z$ be uniform on a finite nonempty $Y$, $\omega$ drawn from a finite conditional law $p_z$, and $C=C(z,\omega)$ the cell of $z$ in a partition depending on $\omega$. Fix $M>0$. Suppose $p_z(\omega)\le A a_{\omega,C}$ with $a\ge0$, $\sum_{\omega,C} a_{\omega,C}\le B|Y|/M$ and $A,B>0$. For every $0<\epsilon<1$, with probability at least $1-\epsilon$,
$$
 \frac{\Pr(C\mid\omega)}{\Pr(Z\mid\omega)}
 =\frac{\sum_{z'\in C}p_{z'}(\omega)}{p_z(\omega)}
 \ge\frac{\epsilon M}{AB}.
$$
If each fiber has at most $KM$ positive summands, the same ratio is at most $KM/\epsilon$ except on probability $\le\epsilon$. Both statements concern realized labels.

## Why it works

**CHECKED** The law of $(\omega,C)$ has mass $s_{\omega,C}=|Y|^{-1}\sum_{z'\in C}p_{z'}(\omega)$. Fibers with $s_{\omega,C}<\epsilon M a_{\omega,C}/(B|Y|)$ sum to at most $\epsilon$. Else divide by the majorant. For the upper test the conditional probability of drawing a point with mass below $\epsilon/(KM)$ within the fiber is at most $\epsilon$. The paper uses surviving positive path sums, normalized again at each retained root after pruning. Only the dominating charges use the earlier tree.

## Limits

**ARGUED** Reusing the original law after deletions would change the event being sampled. If $AB$ grows like a power of the resolution one loses that exponent. The majorant itself is a geometric input, whose full construction I did not independently check.

## Tried on

- **ARGUED** Yang–Mills (2026-12-22), untested as a check on direction or flux labels after discarding rare histories. Try the smallest retained normalization first and compute $AB$. A typical-fiber result leaves the weight of discarded histories and their trace contribution open.
