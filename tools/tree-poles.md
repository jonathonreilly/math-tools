---
name: Counting hidden branches by partitions of resolvent poles
does: Recover the marked core of a generic weighted tree and count every invisible completion.
use_when: A root is cyclic but other sensors see only some branches.
kind: counting
field: Inverse spectral theory
status: proved
checked: Codex checked the residue signs, factorial count and a two-pole ambiguity
source: https://hexagonmath.org/2612.08368v1 Theorems 5.1 and E, pp. 8–9
found: 2026-12-26
---

## Statement

PROVED. Let $A$ be a real symmetric positive definite matrix of known order $n$, with strictly negative off-diagonal entries on the edges of a tree and zeros elsewhere off diagonal. Mark the root $a$ and any additional vertices. For generic weights (excluding lower-dimensional semialgebraic exceptions), the moments $(A^\ell)_{ua}$ for marks $u$, $0\le\ell\le 2n-1$, determine the union $P$ of the root-to-mark paths and at each $v\in P$ the total size $s_v$ of its off-path child subtrees. Exactly $\prod_{v\in P}s_v!$ realizations are possible up to mark-preserving relabeling, allowing topology to vary. All have identical marked resolvents.

## Why it works

PROVED. Cyclicity makes the root Hankel matrix nonsingular. Solve the characteristic recurrence, then use Vandermonde inversion to recover all marked axes in the eigenbasis, fixing signs at the root. Compress to the root complement. Generically each other mark has spectral support exactly its child block. The negative projection of $Ae_a$ onto that block, normalized, gives its root axis. Recurse.

CHECKED. For root resolvent $R=\sum_i w_i/(z-\lambda_i)$, positive distinct poles, $w_i>0$, $\sum w_i=1$, let $\beta=\sum w_i\lambda_i$. The poles of $z-\beta-1/R$ are the interlacing zeros $\mu$ with positive residues $-1/R'(\mu)$. Partition unused poles arbitrarily. Each part gives a child with squared coupling the sum of its residues and root weights the normalized residues. A part of size $b$ has $(b-1)!$ recursive choices, equivalent to cyclic orders, so a partition of $s$ poles with these orders is a permutation. With two poles one obtains either two leaves or one length-two branch.

## Limits

Genericity must hold for every competing assignment. Cyclicity at the original root alone need not identify a marked descendant's support. I did not check the separate random unweighted tree asymptotics.

## Tried on

- Yang–Mills (2026-12-26) — ARGUED, caution for transfer reconstruction. First test cyclicity and whether the operator really decomposes into independent branches. Lattice cycles break the recursion. Within the generic class these ambiguities preserve the spectrum, so they are not examples of hidden smaller gaps.
