---
name: A single pivotality budget across dyadic biases
does: Force a logarithmic cost from simultaneous lower and comparison bounds on biased acceptance.
use_when: A witness is paid for once even though it can be pivotal at many cuts of a random order.
kind: multiscale
field: Boolean analysis and hardness of approximation
status: proved
checked: CHECKED by Codex using a coupling by arrival times and a tail integral. The game-to-order simulation was not fully checked.
source: https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Constant-factor-hardness-of-directed-feedback-vertex-set-September-23-2026/paper.pdf §§5–7, prefix refinement, pivotality, dyadic tails.
found: 2026-12-26
---

## Statement

PROVED · Let \(f:2^S\to\{0,1\}\) on finite nonempty \(S\) be increasing with \(f(\emptyset)=0,f(S)=1\). For each \(j\) permute \(S\setminus\{j\}\) uniformly. Sum over \(j\) the probabilities that **some** prefix, including either endpoint, changes from 0 to 1 on adjoining \(j\). Call the sum \(B(f)\). For the Bernoulli-\(p\) law, \(0<p<1\), write \(h_f(p)=\mathbb E_p f\) and \(I_p\) for the sum of probabilities of a change on toggling each bit. Then \(I_p\le B(f)\), \(h_f(p)\le pB(f)\).

For a jointly sampled pair \(f_u,f_v\) as above on possibly different finite sets, under **one common law**, suppose for each \(i=1,\ldots,M,\ p_i=2^{-i-1}\),
\[
 \mathbb E h_u(p_i)\ge p_i/4,\qquad
 \mathbb E[h_u(p_i)(1-h_v(2p_i))]\le p_i/16.
\]
Then \(\mathbb E B(f_v)\ge M/64\).

## Why it works

CHECKED · Order independent uniform arrival times. The event that \(j\) can be pivotal somewhere uses only the other arrivals. It covers pivotality at time \(p\), and acceptance requires a possible pivot arriving by \(p\). Independence of its own time gives the factor \(p\). The actual pivot identity is time-dependent.

The part of the first expectation on \(h_v(2p_i)<1/2\) is at most \(p_i/8\). Hence \(\Pr[B(f_v)\ge1/(4p_i)]\ge p_i/8\). Integrate the tail over the disjoint intervals \([1/(8p_i),1/(4p_i)]\), each worth at least \(1/64\).

PROVED · To keep this law fixed, order a prefix partition lexicographically and track the first cell where its cumulative Boolean value turns one. Refine membership-first. If cumulative values agree at inherited boundaries, the transition stays in a child of that cell, with the new membership determined by the intermediate boundary. Randomize prefix length **before** drawing the next bias and subset. A deletion forced by any witnessing cut is then charged once. The product comparison in the application also uses CITED junta approximation.

## Limits

Separate scale-dependent witnesses do not yield the sum. At a single scale, even an OR on order \(1/p_i\) bits sampled with probability of order \(p_i\) can make a tail of the required size at constant expected cost if one allows a zero-cost fallback. For the stated normalized endpoints a dictator gives a cost-one fallback.

## Tried on

- Yang–Mills (2026-12-26) · ARGUED, open as a diagnostic. Seek a single nonnegative random budget for seam responses across levels on the same enlarged box. Before using tails, test a center flip of a single plaquette. Its contribution to the action changes sign with the trace, defeating the naive monotone event. A positive comparison valid at every level would still need a group-specific input.
