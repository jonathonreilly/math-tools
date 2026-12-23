---
name: Positive repair of selected moments after convolution
does: Dominate a composed law by a small multiple of a probability measure with exact prescribed uniform moments.
use_when: Two independent pieces have low-mode L2 estimates but subtracting those modes separately could destroy positivity.
kind: construction
field: Finite harmonic analysis and combinatorics
status: proved
checked: Codex derived the compact-group variant and verified normalization, positivity and the domination direction.
source: https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000112-quantum-feistel-beyond-birthday/quantum-feistel-beyond-birthday.pdf §8.2, Lemma 8.3, p. 9
found: 2026-12-22
---

## Statement

**PROVED** (Lemma 8.3). For laws $\mu_i$ on the permutations of $N$ points let $f_i$ be their densities against uniform probability. Let $P$ be the orthogonal projection onto the mean-zero span of centered indicators prescribing images of at most $D$ points, $1\le D\le N$. Put $a=\|P f_1\|_2\|P f_2\|_2$. For independent draws the law $\mu$ of $\pi_2\pi_1$ has $\|P f_\mu\|_2\le a$ and
$$
 \mu\le(1+a)\nu
$$
pointwise for some probability law $\nu$ taking each ordered $D$-tuple of distinct points uniformly to all such tuples.

**CHECKED**. On a compact group with Haar probability, the same domination holds for two probability densities in $L^2$ and a projection $P$ onto any real, mean-zero, closed translation-biinvariant subspace of $L^2$. The conclusion becomes $P f_\nu=0$, with domination almost everywhere.

## Why it works

**CHECKED**. Left and right translations preserve the space and its orthogonal complement. The projection therefore commutes with convolution on either side. For $f=f_2*f_1$, $g=Pf=(Pf_2)*(Pf_1)$. Apply Cauchy–Schwarz inside the integral at each group element to get $|g|\le a$. Set
$$
 f_\nu=(f-g+a)/(1+a).
$$
It integrates to one, dominates $f/(1+a)$, and has the desired vanishing moments. Finite permutation indicators are closed under both translations at each degree. For exactness one removes the whole centered span, not just individual coefficients.

## Limits

This gives one-sided domination and TV at most $a/(1+a)$. It does not give a reverse likelihood bound or control the unremoved modes. Independence of the composed pieces matters. If the moment space grows, an $L^2$ bound on each single mode need not control their total.

## Tried on

- Yang–Mills (2026-12-22) — **ARGUED**, open for two independent conditional boundary rotations on a compact group. Take all matrix coefficients of a finite set of nontrivial representations, including conjugates. Check whether the conditional convolution actually occurs with the same separator law on both boxes. If a common transverse plaquette couples the two factors or the squared mode sum grows with the cutoff, stop. Exact low moments leave a high-mode trace to bound.
- Exact unitary designs (2026-12-22) — **CHECKED** as an existence statement for densities on the unitary group. Use the centered span of balanced monomials through the desired bidegree. It is stable under both translations. Finite support and efficient construction do not follow.
