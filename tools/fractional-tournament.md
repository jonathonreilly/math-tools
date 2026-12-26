---
name: Fractional tournament with one reliable winner
does: Find a short list containing a dominant candidate using reversible comparisons.
use_when: Pairwise decisions away from one candidate may be noisy and cyclic.
kind: construction
field: Quantum query complexity
status: proved
checked: Codex checked the drift by independent draws and the success conditioning by hand.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/A-Nearly-Quartic-Separation-Between-Randomized-and-Quantum-Query-Complexity-October-5-2026/quartic-query-separation.pdf §3, tournament proposition and bounded amplification lemma
found: 2026-12-22
---

## Statement

PROVED. For a fixed oracle let a reversible circuit controlled by two indices use at most $c\ge1$ queries, keep its workspace and output a winner on each distinct unordered pair in $[m]$, $m\ge2$. Write $a_{ij}$ for the probability that $i$ wins against $j$. Require $a_{ij}+a_{ji}=1$ off the diagonal and set $a_{ii}=0$. Take
\[
 T=\lceil\log_2(1000m)\rceil,\qquad \epsilon=(1000T)^{-1}.
\]
With $O(c\sqrt m\,T^2\log T)$ queries on every branch one can return at most $T$ names. If $a_{*j}\ge1-\epsilon$ for all $j\ne *$, the list misses $*$ with probability at most $2m\,2^{-T}+T\epsilon$.

## Why it works

Start with weights one. Draw $p$ proportionally to $w_p$, record it and multiply every $w_i$ by $a_{ip}$. Stop at zero total $W$. CHECKED. Draw two independent names with that law. Their expected directed win probability is half their probability of differing, by exchangeability. Thus the expected new total is $(W^2-\sum w_i^2)/(2W)$. On a miss $w_*\ge(1-\epsilon)^T>1/2$, so Markov gives the first term.

To sample, prepare a uniform index and compare it with every recorded pivot in separate fresh registers. Flag winning every comparison. Orthogonality gives success $W/m$ with exactly the desired conditional law. While the winner is absent this is at least $\gamma=1/(2m)$. With equal chances use zero or a uniform number below $\lceil10/\sqrt\gamma\rceil$ of Grover iterations. For success probability in $[\gamma,1/2]$ the average squared sine in the random branch is at least $9/20$ by the geometric sum. Above $1/2$ use the zero branch for the lower bound. Repeat $\lceil\log(1/\epsilon)/\log(40/31)\rceil$ times. Rotation keeps the same good ray, so first success introduces no bias. Stop on failure and charge at most $\epsilon$ per stage up to the first hit.

## Limits

A list needs a separate verifier. A majority on average gives no product lower bound along a hostile history. The ideal drift is classical, the query saving needs coherent access including inverses. The full oracle construction was not independently formalized.

## Tried on

- Yang–Mills (2026-12-22) — ARGUED, no direct use. Ranking trial transfer states cannot certify a uniform bound over their orthogonal complement. Two identical trial-space compressions with different extra eigenvalues already defeat this test.
