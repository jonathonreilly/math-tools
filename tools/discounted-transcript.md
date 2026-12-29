---
name: A common discounted potential for interleaved queries
does: Lower-bound the number of possible messages by a one-coordinate game and separate every loss in the bound.
use_when: An adaptive algorithm can switch tasks at will and chooses its certificate only after the transcript.
kind: bound
field: Decision trees
status: proved
checked: CHECKED the common adversary recursion and the signs of the five logarithmic terms.
source: https://doi.org/10.5281/zenodo.25651056 §4.1–4.2 and §4.5, Theorem 8 converse and Proposition 11
found: 2026-12-26
---

## Statement

PROVED. Use the [singleton certificate model](zero-path-labels.md) with \(r\) rows. For \(\lambda\ge0\) let \(\delta=e^{-\lambda}\). In a single row mix over ordered lists of distinct probes with a private letter \(D\). A responder sees each probe and past answers, and may give the first hit or continue with zero. Pay \(\delta^j\) times the indicator of a legal letter at termination after \(j\) probes. Let \(v\) be the maximin expected payoff. Then every correct list of \(M\) words at depth at most \(A\) satisfies
\[
 \log M\ge-r\log v-\lambda A.
\]

## Why it works

PROVED. Fix a single minimax response law, use independent local randomness across rows and suppress redundant probes. For each proposed letter let its weight be the optimal future discounted payoff from this local history against that law, frozen at its success indicator on a hit. Initially each is at most \(v\). For each word multiply row weights. A probe changes only one factor, whose discounted conditional mean cannot increase even given the global past. Sum over all words before stopping, since the selected one is unknown. Its terminal product is one.

CHECKED diagnostic. Let \(S_h\) be the undiscounted sum at node \(h\), \(P\) the transcript law, \(\tau\) the terminal depth and \(k_h=\delta E[S_{\rm child}|h]/S_h\). Tilt the next-answer probabilities proportionally to \(S_{\rm child}\), obtaining \(P^*\). On reachable paths \(S>0\) by backward induction. Summing the log likelihood ratios gives
\[
 \log M+r\log v+\lambda A=
 \log(Mv^r/S_0)+\lambda E(A-\tau)+E\log S_\tau+
 E\sum_{h\text{ internal on path}}-\log k_h+D(P\Vert P^*).
\]
All five terms are nonnegative.

## Limits

Response probabilities must be common to every candidate word. An adversary informed of the private letter cannot be used in this product. A worst-case budget is essential to the stated converse. The matching upper bound uses coding and a separate price update.

## Tried on

- Yang–Mills (2026-12-26). ARGUED. No direct use seen. Conditional updates in different slabs share boundary data. A single response law satisfying all tilted inequalities would need proof.
