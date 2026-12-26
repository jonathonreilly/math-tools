---
name: Spectral truncation on repeated representation copies
does: Bound a common Fourier block using the density tail and its multiplicity in a larger permutation module.
use_when: One can enlarge an observation slightly to make a hard mode appear in many orthogonal copies.
kind: bound
field: Representation theory and Markov chains
status: proved
checked: Checked truncation without equivariance and the skew-tableau count (Codex, by hand)
source: OpenAI 238 [§3, repeated copies lemma and §4, multiplicity amplification](https://github.com/openai/math/blob/25d68c071b4859f800ddbe07a3d51f37830104d2/preprints/Routing-densities-and-representation-contraction-for-Thorp-sweeps-September-26-2026/paper.pdf)
found: 2026-12-22
---

## Statement

PROVED. A probability on a finite group induces a symmetric Markov matrix $Q$ on a transitive $M$-point set. Let $Q=A+E$ entrywise with $A,E\ge0$, $A_{ij}\le B/M$, and all row and column sums of $E$ at most $p$. If an irreducible $\lambda$ occurs $m>0$ times, its common block satisfies

$$
 \|Q(\lambda)\|_{\rm op}\le \sqrt{B/m}+p .
$$

In particular if $L=\max_x M^{-1}\sum_y(MQ_{xy})^{1+a}$, $a>0$, one may use $B>0,\ p=LB^{-a}$. In the ordered $k$-injection action of $S_N$, for $\lambda=(N-j,\nu)$, $|\nu|=j\le k$ and $N-k\ge j$, one has $m=\binom{k}{j} f^\nu$ with $f^\nu$ the number of standard tableaux of $\nu$.

## Why it works

CHECKED. Each orthogonal copy contains a unit maximizing vector for $Q(\lambda)$. Since $\|E\|\le p$ by the two Schur bounds, each vector has image under $A$ of length at least $(\|Q(\lambda)\|-p)_+$. Sum their squares against $\|A\|_{\rm HS}^2\le(B/M)\sum A_{ij}\le B$. The clipped matrix need not preserve any copy. Discard entries above $B/M$ for the moment version. By the CITED branching rule, remove a first row segment of length $N-k$ from the shape. Its remaining row is disjoint in columns from the tail, hence any interleaving of their increasing orders is allowed.

## Limits

CHECKED. With $0<a\le1,\ L\le m^{a/4}, B=\sqrt m$ the bound is at most $2m^{-a/4}$. One-sided row tails do not give the same Schur estimate. Artificially adjoining an identity factor multiplies the density cap along with multiplicity. I did not verify the full multiscale density estimate in §4.

## Tried on

- Yang–Mills (2026-12-22). ARGUED, open and worth testing for transfer bands. Compare the increase in multiplicity with the increase in the clipped second moment after adding boundary labels. Require the same physical block on every copy. Kill the proposal if the gain is only a spectator factor, or Gauss projection removes the copies. Even a favorable ratio must still be summed over the physical spectrum.
