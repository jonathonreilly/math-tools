---
name: Simultaneous tail and shell control for a weighted Hamming list
does: Choose a single binary word giving both concentration and near-binomial individual shell bounds against a list.
use_when: Tolerances are chosen after the word and entries have rational weights or multiplicity.
kind: construction
field: Computability and probability
status: proved
checked: CHECKED by Codex by averaging the exact rational cost and checking both constants
source: https://doi.org/10.5281/zenodo.25649167 p. 3 Lemma 2, pp. 4–7 for the use on windows
found: 2026-12-26
---

## Statement

PROVED. Given a finite weighted multiset of length-L binary words with \(L\ge1\), weights \(w_v\in\mathbb Q_{\ge0}\), total T, one can compute z such that, writing \(j_v=d_H(z,v)\),
\[
 \sum_{|j_v/L-1/2|\ge\epsilon} w_v\le4T\,2^{-\epsilon^2 L}
 \quad(\epsilon>0),\qquad
 \sum_{j_v=j}w_v\le4(L+1)T\,2^{-L}\binom Lj
 \quad(0\le j\le L).
\]

## Why it works

CHECKED. Minimize the sum with weights \(w_v\) of
\[
 2^{\lfloor(j_v-L/2)^2/L\rfloor}+\frac{2^L}{2(L+1)\binom L{j_v}}.
\]
Under a uniform word the second summand has mean 1/2, by cancellation on each shell. The first has mean at most \(1+\sum_{k\ge1}2^{k-1}2e^{-2k}<3/2\) by the fair binomial tail. At score at most \(2T\), restricting to either bad set proves both bounds, paying two for the floor. For randomized lists attach the list probability to each entry, so expected counts need no independence.

CHECKED refinement. Instead of searching all words, expose bits successively, keeping the smaller conditional expected score. At depth i and current distance j to one prefix, average the displayed cost at \(j+B\), \(B\sim\mathrm{Bin}(L-i,1/2)\). This uses only finite rational sums.

## Limits

The second estimate alone wastes L+1 at small deviations. This does not exclude a close hit if its weight is tiny. The computability-theoretic converse uses a nonuniform finite layer program, not checked in full.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, no direct use. Selecting one boundary word against a list cannot dominate the Wilson integral.
- Constructive discrepancy (2026-12-26) — ARGUED, untested for simultaneous rare-event constraints in sign balancing. The initial test is whether a binomial shell remains computable under the imposed sign constraints.
