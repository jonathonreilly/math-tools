---
name: First-moment tails after deleting overlapping witnesses
does: Make the weighted sum of local events small after a limited number of deletions by bounding products on disjoint supports only.
use_when: Repeated use of the same random input ruins ordinary high moments, and a small exceptional set can be paid for.
kind: concentration
field: Information theory and probabilistic combinatorics
status: proved
checked: Assistant checked ordered counting, conditional factorization and the extension to indicator weights
source: https://arxiv.org/pdf/2612.36958 §4.2 (24)–(28) pp. 9–10, especially after (27)
found: 2026-12-29
---

## Statement

PROVED (abstracted from the decoding argument). On a finite set of inputs let a finite family of labels \(i\) have nonempty supports \(S_i\) of size at most \(K\) and nonnegative integrable weights \(w_i\). Different labels can have the same support. Given an integer \(h\ge1\), suppose
\[
 E\prod_{j=1}^h w_{i_j}\le\prod_{j=1}^h b_{i_j}
\]
for every list with pairwise disjoint supports, with deterministic \(b_i\ge0\). Set \(B=\sum b_i\). For \(t>0\),
\[
 \Pr\left\{\min_{|D|\le K(h-1)}\sum_{S_i\cap D=\varnothing}w_i>t\right\}
 \le (B/t)^h.
\]
The paper uses independent input rows conditional on read counts and takes the corresponding conditional first moments for \(b_i\). The product bound suffices even for dependent inputs.

CHECKED extension. For indicator weights, the probability that no such \(D\) hits every active support is at most \(B^h/h!\).

## Why it works

CHECKED. Sum products over ordered disjoint lists of length \(h\). Its expectation is at most \(B^h\) by dropping disjointness after taking expectations. If every allowed deletion leaves sum greater than \(t\), each prefix of length below \(h\) can extend with total weight greater than \(t\), since the already used support fits the budget. Thus the sum exceeds \(t^h\). For indicators one surviving list gives all \(h!\) permutations. This last argument needs only the ability to keep picking active disjoint witnesses.

PROVED application. Form tuples of at most \(K\) reads, with support their source rows. For a \(j\)-tuple \(y\) give it weight
\[
 Q_j(y)\big/\max_{\pi}M^{|\pi|}\prod_{C\in\pi} Q_{|C|}(y_C),
\]
where \(M\) is the number of rows, \(\pi\) ranges over set partitions of the positions, and \(Q_j\) is the law of \(j\) reads from one random row. Use zero if the denominator vanishes. With independent identically distributed rows, independent read noise and fixed counts at most \(K\), the true source partition yields expectation at most \(M^{-|\pi|}\). There are at most \(M^{|\pi|}K^j\) tuples of this pattern. Hence \(B\le\sum_{j=1}^K K^j|\Pi_j|\), with \(\Pi_j\) all set partitions. A threshold exponential in row length and \(h\) proportional to \(M\) now give a tail exponential in total file size. Averaging scores over all affordable choices of retained occurrences removes the decoder's need to know their origins.

## Limits

CHECKED. A bound only on each individual expectation is insufficient. Give \(h\) singleton supports the same Bernoulli weight with mean \(\epsilon\). All survive at least one at a time after \(h-1\) deletions with probability \(\epsilon\), which can exceed \((2h\epsilon)^h\) for \(h>1\). The deletion set can depend on the realization. Using it in a partition function requires an estimate for its cost.

## Tried on

- Yang–Mills (2026-12-29) — CHECKED for the local excess events of [Wilson link costs](wilson-link-costs.md). The product bound follows by a joint exponential tilt even for neighboring disjoint supports. ARGUED, open for a contour argument. First bound the cost of restoring the deleted links in the doubled and undoubled volumes. A fixed cost per exceptional link times a positive density cannot meet the pressure target.
