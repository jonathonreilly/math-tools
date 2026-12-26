---
name: Virtual closing edge for online greedy paths
does: Equalize the marginal selection probabilities of path edges by using another arrival as a virtual closing edge.
use_when: A path has endpoint advantages, and the comparison needs a guarantee for each weighted edge.
kind: comparison
field: Online matching
status: proved
checked: Reader derived the coupling and boundary recurrence, including the sign for even lengths
source: https://arxiv.org/pdf/2612.40856 §§5.3 and 6.4, pp. 11 and 16–17, Lemma 6.6
found: 2026-12-26
---

## Statement

PROVED, odd path case with a spare type. In $m$ independent uniform draws on $m$ types fix an isolated greedy path of odd length $5\le\ell<m$ (one type per edge), independent of the draws. Choose a fixed outside type. When it first occurs, if neither boundary edge has been selected, permanently disable both endpoint vertices. Do not otherwise change greedy on the path. Process that outside type normally elsewhere. Every path edge is selected with probability at least
$$\frac{1-\exp[-2(1-e^{-1})]}2.$$

## Why it works

CHECKED. The actual path and trigger have exactly the availability history of a cycle of even length $L=\ell+1$ with a zero-reward closing edge. One arrival can trigger several disjoint paths because the assertion is marginal. For a given real edge, the gain in selection probability at the next draw is its current availability probability divided by $m$, decreasing in the number of draws. Concavity makes a Poisson number of draws of mean $m$ a lower bound.

In independent unit-rate streams put $x=1-e^{-t}$. On a path of $j$ edges the probability both boundary edges remain unchosen is $H_1=1-x$, $H_j=1-2\int_0^x H_{j-1}(u)du$, conditioning on the first selected boundary. Hence a cycle edge has probability $\int_0^x H_{L-1}(u)du$. This is the Taylor sum of $(1-e^{-2x})/2$ through degree $L-1$ plus **half** its degree-$L$ term. For even $L\ge4$ the surplus over the full series is at least $2^{L-2}x^L(1-4x/(L+1))/L!$ by alternating remainders.

## Limits

The outside event does not disable the opposite end after a real boundary choice. It must have the same unit sampling rate. When $\ell=m$ there is no spare type. The paper uses coefficient extraction to handle this separately, which I did not fully check.

## Tried on

- Yang–Mills (2026-12-26), ARGUED. A virtual edge changes a Gibbs law unless an independent identity restores it. No use identified.
